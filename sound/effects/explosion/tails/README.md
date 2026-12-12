Explosion tail asset slot

The explosion acoustic profile currently layers the existing explosionfar.ogg and
explosion_distant.ogg recordings by blast size as provisional endings. Add authored
small.ogg, medium.ogg, and large.ogg recordings here, then update the corresponding
small_size_tail, medium_size_tail, and large_size_tail paths in
code/datums/acoustic_system.dm. Keep these as distinct, short tail layers rather
than replacing the explosion report samples.
