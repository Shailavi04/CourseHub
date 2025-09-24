<?php

// app/Models/Permission.php
namespace App\Models;

use Spatie\Permission\Models\Permission as SpatiePermission;

class PermissionCustom extends SpatiePermission
{
    public function module()
    {
        return $this->belongsTo(\App\Models\Module::class);
    }
}
