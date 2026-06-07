<?php

declare(strict_types=1);

namespace App\Model;

use App\Interface\Cacheable;

class User implements Cacheable
{
  public function __construct(
    private readonly int $id,
    public string $name,
  ) {}

  public function jsonSerialize(): array
  {
    return [
      'id' => $this->id,
      'name' => $this->name,
    ];
  }
}
