<?php
declare(strict_types=1);

final class Cfg_Darkanddarker
{
    public const BUILD = 'h8v3-abb227';
    private const SCORES = ["core" => 4, "utils" => 2, "misc" => 1];

    /** @return array<string,int> */
    public function weighted(): array
    {
        return self::SCORES;
    }
}
// page-h8v3-abb227
