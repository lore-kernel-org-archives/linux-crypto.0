Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796972416;
	b=WcSpUO74AJR0RG+OG11RRbE+iN80RfDLH/fxJmeYhomxLPNgFjzseYjyLQTXFKpL1YRl
	 MQ4XIm3l9DsTLqCPTafUlLdEbKLJREPlhtGbNflW1iH6UDZ6oiRWl7pyMWW9iooX2Exgh
	 mJN/BbFqgWUb6nJLcpxYEBY65CLsuAlNSp2Qkb40ed5eqw3uqkNV/1vj4dBQaZUqakxYh
	 W68aiyrLk/O+RK3h8o1hdKZs4mCCL9rcKBjVzYGObyOStLfwg+7qbzg6aFMD2P2zP5l5Y
	 IfaviiC6i9wBNnpHAPgPqTHaNqZKSDKcc1uMd5zX4X2S8o6CsE3FuPG7PCJyl3iwXcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972416;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=IWg+ei1H51yPqn+d+cc4qA9iMtX/psGXFMw+/W1WRpI=;
	b=Se9/R1kybHNahZthLb01fYzzYCjUVpUTD+7IhYLVxB99cZHtp4+FuZx7BBCk0i4A0ZoN
	 Wl3LZVcUboJY83Mff1kLtWXn94Tt27lUcgzfciOBkMxYlC4gmZaXwba+gB41ouX899DZ2
	 LsTQwFwlX4ez2LEWhmzp75uYjMVLAmACHi9k1WBSVCzMVByJMih1vbJZYzrhyjMrduTpK
	 +Y3UUxTkXKN/8R3Nfv8B7vyApCrUfWybCm2S37AXDGsj71TF8+7XAAk7tG0JjEamTB2ae
	 sVMMVwnBF7IlnNB4YTJQ6r1vR2Lb8u97ASC26xtSodGhZZzaY1nBZLmPFQ3wATWkL1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b="C/fWArvM";
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E898C606A327;
	Fri, 11 Dec 2026 07:00:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E898C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=C/fWArvM
Received: by linux.microsoft.com (Postfix, from userid 1127)
	id 8A33220B7169; Thu, 10 Dec 2026 23:00:11 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 8A33220B7169
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796972411;
	bh=IWg+ei1H51yPqn+d+cc4qA9iMtX/psGXFMw+/W1WRpI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=C/fWArvMfFUD+HUyZo+IcOUIeDG83TWn/6qgeAlSEIZWkIAjo8rDzRGAgqBTsP3qn
	 zYlTQdl7L3oJ5mmIVUTF5H5QJzssjoCM1D4K16EPBbWwLpHkmH5CItbBO3AjTJBRxi
	 yGh40bDZydrL36cK2t1afl25hSNpDs9aDcO44sPM=
Date: Thu, 10 Dec 2026 23:00:11 -0800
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
Message-ID: <axufexjNo4l7F8Hh@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <20261210163806.1246348-2-ssengar@linux.microsoft.com>
 <20261210205228.GCaxsRDNMBTiH0nrga@fat_crate.local>
 <20261210230426.GB1957487@google.com>
 <20261210232437.GDaxs0teJz2rz796Yc@fat_crate.local>
 <axt+nTj2GWI49arU@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
 <20261211063227.GFaxuY-0d3nbJ5VO5r@fat_crate.local>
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
	protocol="application/pgp-signature"; boundary="N/Oo0tcUr8SkYH/X"
Content-Disposition: inline
In-Reply-To: <20261211063227.GFaxuY-0d3nbJ5VO5r@fat_crate.local>


--N/Oo0tcUr8SkYH/X
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 10:32:27PM -0800, Borislav Petkov wrote:
> On Thu, Dec 10, 2026 at 08:39:57PM -0800, Saurabh Singh Sengar wrote:
> > Thanks everyone for the feedback. I'll drop this approach.
> >=20
> > Ard, if you post your cpu_features_enabled() work, or convert the
> > x86 glue along those lines, I'm happy to test it on a 640-vCPU
> > Hyper-V guest and report the boot time impact.
>=20
> I'm still unclear on what we're even optimizing here: a big fat guest whi=
ch
> runs all crypto libraries? Or an allmodconfig? Or what is the use case he=
re
> we're wasting energy on?
>=20

The use case is reducing boot, kexec and reboot time for large cloud
VMs running a standard distro kernel config.

Even when crypto drivers are configured as modules, core built-in
subsystems (such as BPF, IPv6 etc) directly select crypto and the CRC
libraries. Since the arch-optimized x86 implementations now live in
lib/crypto/ and patch static calls via subsys_initcall, those initcalls
run on every boot regardless of whether the guest workload uses crypto.

The patch touched all lib/crypto and lib/crc files only to keep
their initcall pattern consistent; in my guest config, unused ones
like BLAKE2B, CURVE25519, NH, and SM3 remain =3Dm or disabled.

- Saurabh

--N/Oo0tcUr8SkYH/X
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQSOqWrMiH3/c1LKmklbHLbp+maJpgUCaxufdgAKCRBbHLbp+maJ
pihEAP9J8rxBs3zKX3lVoRdr/fJKOFfy3DDqQmVSP6EqEfWI6wD8DGcpYipf3iKA
vepincXZbGjXzo3YhkvXTfc/8QP8ZgU=
=1SDM
-----END PGP SIGNATURE-----

--N/Oo0tcUr8SkYH/X--
