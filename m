Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992524;
	b=PDdxq6JCKBPY13XT2Mhmo39tGzcx5TS4GVeG09NdpHGo9jz+Ax/2uvGs1YszNu1PGcUC
	 XEonTlsmqhpcBs9srHDJ9bjanRdZErdBVOAU33DUiUn1xM0F5p8RlKVlZrNYhkEqCeKU6
	 +MyLGEGEVxTzWZZBIfu3/RtXP4wKOd/xdo08kmaCAiPWOWL9aTpbAQkwRP5GEcGFsRuRZ
	 gkVuh3otAAAhVJGAIZuAEuCZankD/6W9pZ+3W42doe+JPzmQ6wpxI7ZUXYNo7gXpqlUV+
	 vzQMsNckg3HhaHoqg5eQP1BgyJzQEu56MYjkJGSPnkwmw0yPp5vBog0bE6PvmD3yNcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992524;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=PcvOWJzStYGs6hF4/EtbXUGhoBwKG06g3VekNuz+oWA=;
	b=PU2Png/rq9TZqPwCm6Dv+AxrhTd1epJUS+5pTx6b7aPjUb2SQ8EuelC2gLhkBX+RSmbd
	 GbsQlDRQKQNJIFGC/NKCwJ5eWZzPQWgsMDzkW9Lc8wiqi718clIAh2Wilg6f5OCTU4YJK
	 ChX/sEVh67sml3VzGzSLQ3bHlqJ4b5u3AIDz3GfF/frMTDHxpHBWUAzis26xkPdzGOP+R
	 qhkwEH/6CEwHVl2UV2BIP2HGibvzGHMkTMDR88mZe6nEb2aErTPFgsD93xi9Vl4X0twbW
	 62FqaUXrxZeJmMIGJ0o7FyITg8ZqQrfr4SrdO6rVrU7u6gdXwY3lS1qRTbd1HzW5FCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=LiAyR5ou;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EB683606A6A7;
	Fri, 11 Dec 2026 12:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB683606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=LiAyR5ou
Received: by linux.microsoft.com (Postfix, from userid 1127)
	id 6ECC020B7167; Fri, 11 Dec 2026 04:35:19 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 6ECC020B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796992519;
	bh=PcvOWJzStYGs6hF4/EtbXUGhoBwKG06g3VekNuz+oWA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=LiAyR5ou5zXrcGTtise5i0NSX7E8j4vzCEOOIJZMEttEtRJND2Zhjigo+VDpF2Dzt
	 5gUpxqmrqq2OvRMxWKjqkPEJw3RYcdYZ+6E94DwCHbbSFi3ziM+2cPgC0xPTaDt6KK
	 XWJ0a58wAVV91sgZRp8rNTebjms2+9PjIiUn+888=
Date: Fri, 11 Dec 2026 04:35:19 -0800
From: Saurabh Singh Sengar <ssengar@linux.microsoft.com>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Borislav Petkov <bp@alien8.de>, Eric Biggers <ebiggers@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	linux-crypto@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H . Peter Anvin" <hpa@zytor.com>,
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
Message-ID: <axvuB7bxqZ+nIfMp@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <20261210163806.1246348-2-ssengar@linux.microsoft.com>
 <20261210205228.GCaxsRDNMBTiH0nrga@fat_crate.local>
 <20261210230426.GB1957487@google.com>
 <20261210232437.GDaxs0teJz2rz796Yc@fat_crate.local>
 <axt+nTj2GWI49arU@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
 <029aeef2-a7dc-4d6b-933b-59d4ec271a89@app.fastmail.com>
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
	protocol="application/pgp-signature"; boundary="SVWdSPTiRY9LCWV+"
Content-Disposition: inline
In-Reply-To: <029aeef2-a7dc-4d6b-933b-59d4ec271a89@app.fastmail.com>


--SVWdSPTiRY9LCWV+
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 10:35:53AM +0100, Ard Biesheuvel wrote:
> On Fri, 11 Dec 2026, at 05:39, Saurabh Singh Sengar wrote:
> > On Thu, Dec 10, 2026 at 03:24:37PM -0800, Borislav Petkov wrote:
> >> On Thu, Dec 10, 2026 at 11:04:26PM +0000, Eric Biggers wrote:
> >> > Speeding up boot is valuable, even if it's only by a little bit (and
> >> > mainly affecting systems with huge number of CPUs).
> >>=20
> >> I don't mind at all when one is speeding up the boot, as long as it is=
 not
> >> a hack.
> >>=20
> >> --=20
> >> Regards/Gruss,
> >>     Boris.
> >>=20
> >> https://people.kernel.org/tglx/notes-about-netiquette
> >
> >
> > Thanks everyone for the feedback. I'll drop this approach.
> >
> > Ard, if you post your cpu_features_enabled() work, or convert the
> > x86 glue along those lines, I'm happy to test it on a 640-vCPU
> > Hyper-V guest and report the boot time impact.
> >
>=20
> I pushed the PoC branch here:
> https://git.kernel.org/pub/scm/linux/kernel/git/ardb/linux.git/commit/?h=
=3Dx86-crypto-alternatives

Thanks. I tested all 9 commits on next-20261210 in a 640-vCPU Hyper-V
guest (AMD EPYC 9965), with the crypto libraries built in. I see improvement
of 80 ms.

I understand this POC is only first draft and we can improve alot further,
extending this to other crypto initcalls, optmizing more static_call_update.

- Saurabh

--SVWdSPTiRY9LCWV+
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQSOqWrMiH3/c1LKmklbHLbp+maJpgUCaxvuAAAKCRBbHLbp+maJ
plybAP0V4sU7eR4e7flvF2zu1qXZJNcL9RtDmXmBcFBQbXj5PwD/XJyUtdH0Yw65
SY3V29DLXWfXEnWrJgVd7ddsdJxCAAs=
=dTiC
-----END PGP SIGNATURE-----

--SVWdSPTiRY9LCWV+--
