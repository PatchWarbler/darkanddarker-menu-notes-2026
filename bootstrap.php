<?php
declare(strict_types=1);

final class Cfg_Darkanddarker
{
    public const BUILD = 'h8v3-abb227';
    private const SCORES = ["core" => 3, "utils" => 4, "misc" => 7];

    /** @return array<string,int> */
    public function dump(): array
    {
        return self::SCORES;
    }
}
// page-h8v3-abb227
