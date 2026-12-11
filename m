Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796964008;
	b=clyuoAz3YGLUmfR8iYEyuZDINUtkP9G85zCd7l2G+R5romY84+B5o7TR0f27kYrR1caY
	 2se1GuQEPe0mPhSlprS9mgPw1MGi7VgcqWzof6++hJkIZ93cw9U6nmbn3TNMsWZDdj6Nj
	 Ok8SVv7WFG5x2jaA6LTTfd6OayK8S7V3lSQ2jl2ntGYJdUtD9GfX8miaEnXHDWd0JeGH3
	 GFB2tTozrQQJWAkiWm5YtL7Yuufnsa8vdA4rjGr2N3TsQvUdNTrC4ZyLt35cZcRMAjlJR
	 ESxjqntySwdEX4rDTjVl3UV6yh7uHNCp/hkjjXh3uu87Nz4kRdfWOmll2i+jMFlcFww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964008;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=pY3P066I3j04/5ar5xK+MeJYn3/yzMUkvkGi2ixzxoA=;
	b=VxdTrnPtHjApQOR1jMIrqbLVV20ZK+xvqhhtplW3fdYg/hWGly6AIy7UDa3CoWuydwCf
	 0ecqovmTRfKIXc62udOROqp98N9rmhrmwldKQNeXUi16EMXfCbrUxOC5U/ejqQDHhc9GA
	 DgdRvaPWaxySqFiurZ3O6aaazaNdPPqmDh0Z1Hr06IlqRA7tlc4NQ6RqSb/8tBBpQN4P5
	 AUasJYWnyhkwSj7gmmxwT7i3DEoPcNRoIOQgNpWYF62TNfceHYfHYob6QCXgMT9SVdJtE
	 wJ9nifnd65htlOZA45ZfiTDdfIXKhmybgP1A8xQKrAA//dj5MAnXkOde7wYN5MDVKoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=N5DY5CZJ;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB833606A31A;
	Fri, 11 Dec 2026 04:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB833606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=N5DY5CZJ
Received: by linux.microsoft.com (Postfix, from userid 1127)
	id 5512420B7167; Thu, 10 Dec 2026 20:39:57 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 5512420B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796963997;
	bh=pY3P066I3j04/5ar5xK+MeJYn3/yzMUkvkGi2ixzxoA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=N5DY5CZJVlZ8cLYquzhZCbt6M1x3Kc4Db8Qe6b2XjFjpsH71jSSyg4iPMC1gAE4E4
	 UacwUz4V8OhhuFErFlmJeLcIwJW2nrGj7/dHCF180tfs6A9ev5gH6+iG+cW4ueHLog
	 FhR7nDvSrttfj/Vb7G2CqMu5KCYIleZb6E85VLIA=
Date: Thu, 10 Dec 2026 20:39:57 -0800
From: Saurabh Singh Sengar <ssengar@linux.microsoft.com>
To: Borislav Petkov <bp@alien8.de>
Cc: Eric Biggers <ebiggers@kernel.org>, Ard Biesheuvel <ardb@kernel.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	linux-crypto@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Daniel Gomez <da.gomez@kernel.org>,
	Sami Tolvanen <samitolvanen@google.com>,
	Aaron Tomlin <atomlin@atomlin.com>, linux-modules@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Mark Rutland <mark.rutland@arm.com>, linux-kernel@vger.kernel.org,
	ssengar@microsoft.com, srivatsa@csail.mit.edu,
	jloeser@linux.microsoft.com
Subject: Re: [RFC PATCH] lib/crypto, lib/crc: Select optimized code before
 SMP bringup on x86
Message-ID: <axt+nTj2GWI49arU@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <20261210163806.1246348-2-ssengar@linux.microsoft.com>
 <20261210205228.GCaxsRDNMBTiH0nrga@fat_crate.local>
 <20261210230426.GB1957487@google.com>
 <20261210232437.GDaxs0teJz2rz796Yc@fat_crate.local>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="QTxElEm7WY4oFjv8"
Content-Disposition: inline
In-Reply-To: <20261210232437.GDaxs0teJz2rz796Yc@fat_crate.local>


--QTxElEm7WY4oFjv8
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 03:24:37PM -0800, Borislav Petkov wrote:
> On Thu, Dec 10, 2026 at 11:04:26PM +0000, Eric Biggers wrote:
> > Speeding up boot is valuable, even if it's only by a little bit (and
> > mainly affecting systems with huge number of CPUs).
>=20
> I don't mind at all when one is speeding up the boot, as long as it is not
> a hack.
>=20
> --=20
> Regards/Gruss,
>     Boris.
>=20
> https://people.kernel.org/tglx/notes-about-netiquette


Thanks everyone for the feedback. I'll drop this approach.

Ard, if you post your cpu_features_enabled() work, or convert the
x86 glue along those lines, I'm happy to test it on a 640-vCPU
Hyper-V guest and report the boot time impact.

Separately, as mentioned below the --- in this patch, I've posted a
patch that batches the static call text patching, which reduces the
cost of the cross-CPU syncs on systems with many CPUs:

https://lore.kernel.org/all/20261209183846.1067377-2-ssengar@linux.microsof=
t.com/

It is independent of this change. Any feedback on it would be great.

- Saurabh

--QTxElEm7WY4oFjv8
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQSOqWrMiH3/c1LKmklbHLbp+maJpgUCaxt+mQAKCRBbHLbp+maJ
pl3DAQClCkwJb8zyf3NdvvFE1pN0h4AmanxPa/zs0scGo0wxkQEAzfROb46WTKks
GD4OMESF+RjAe8QD2sTOJKDhH4N90wM=
=Ke2u
-----END PGP SIGNATURE-----

--QTxElEm7WY4oFjv8--
