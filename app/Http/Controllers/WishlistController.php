<?php

namespace App\Http\Controllers;

use App\Models\Course;
use App\Models\Wishlist;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class WishlistController extends Controller
{
    public function index()
    {
        $userId = auth()->id();
        if (!$userId) {
            return response()->json([]);
        }

        $wishlist = Wishlist::where('user_id', $userId)->get();
        return response()->json($wishlist);
    }

    public function studentWishlist()
    {
        $user = Auth::user();

        // Fetch courses that the logged-in user has added to wishlist
        $wishlistCourses = Course::whereIn('id', function ($query) use ($user) {
            $query->select('course_id')
                ->from('wishlists')
                ->where('user_id', $user->id);
        })->get();

        return view('frontend.dashboards.studentWishlist', compact('user', 'wishlistCourses'));
    }

    public function toggle(Request $request)
    {
        $courseId = $request->course_id;
        $userId = Auth::id();

        if (!$courseId) {
            return response()->json(['status' => 'error', 'message' => 'Course ID missing']);
        }

        $wishlist = Wishlist::where('user_id', $userId)
            ->where('course_id', $courseId)
            ->first();

        if ($wishlist) {
            $wishlist->delete();
            return response()->json(['status' => 'removed']);
        } else {
            Wishlist::create([
                'user_id' => $userId,
                'course_id' => $courseId,
            ]);
            return response()->json(['status' => 'added']);
        }
    }
}
