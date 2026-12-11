Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000097;
	b=ZT6P3OpZDdj8I79qK+bm5zgoOG1vow9Bcmbjz3+zqWr5AxwKxnha6GR/xOUzJMoQljWA
	 ZZyFgQt++tD42ZHPIsNxgJ44vYNi0b0yONN/trSpCe588ESnya2II7MbWSV6Tgvt+Ukyp
	 tcMiQj8K9BzLrtAasUgF1wwfB09G5fdU2z4Ir06M8rsAk/Rt8gmHrlrsDx5wS5hhCCmye
	 6iKGEoqOTCW+JO9iCoywIBDoidMq6OSF2OZuEhaPXQerAdy+yZvI6SiIQlEh4D1cZ0WLU
	 ocsJsyl9BmKW2nBIBaQl8JghAOYJQvcDdiO9b1Rn1rbNuyHs+2wMzA1tZR7LzNa+WgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000097;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=yWTs9JVgUiiaootVz7dnwBbXbL3sQ/dfaqAV3nia5Kg=;
	b=nZhim24FjOzuqUNZlTgagnyzXPedUDD1JpBMP7AyXkn82RuwJmWx+gj4aUk2KfRmYfqN
	 QRokWUqDDUz+7y7xeZ3JlhhVMOG7PBYJJFu+nk7B4VqcDySeV26wzSdMRSo4HORzL0Gkp
	 Ea2AjIgl1Ir24PQkeXpQb/+UbA41IjW8XuKelpbt3nVPUozjudPgAcfwOX87Gq7ffJeOL
	 Lp/2Z9N6vk9vt3+PfLR2RkRF9xWqeUbFmEvdOwPCnYt5xDCskrEz2PF0DSsy2yJ1VR69Z
	 m8O9ESwSt1LKzB4GUxLuj5y9XldV6pRr05ypTpsrrAn9+sCDwqhAntNzDG7EDsEXZsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=EQI3ac6v;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56E9F606A31A;
	Fri, 11 Dec 2026 14:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56E9F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=EQI3ac6v
Received: by linux.microsoft.com (Postfix, from userid 1127)
	id BE9FC20B7167; Fri, 11 Dec 2026 06:41:32 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com BE9FC20B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797000092;
	bh=yWTs9JVgUiiaootVz7dnwBbXbL3sQ/dfaqAV3nia5Kg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=EQI3ac6v6II9IyV5tujvUMotQKDI326sTr9QBGjbpJXJbWRX0zfDpCyz/MkNunaoY
	 neNXIEnm9/yHJiC/h617ZmXmAHWFludCkBjgJO45FUpJbayu0eOpQxeY1Eyx0xANNe
	 9SA0V9yi+3ciYlnQR06g7IrHkU+B5fsjx6mH8bKU=
Date: Fri, 11 Dec 2026 06:41:32 -0800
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
Message-ID: <axwLnEZbI/WvMV7N@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <20261210163806.1246348-2-ssengar@linux.microsoft.com>
 <20261210205228.GCaxsRDNMBTiH0nrga@fat_crate.local>
 <20261210230426.GB1957487@google.com>
 <20261210232437.GDaxs0teJz2rz796Yc@fat_crate.local>
 <axt+nTj2GWI49arU@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
 <029aeef2-a7dc-4d6b-933b-59d4ec271a89@app.fastmail.com>
 <axvuB7bxqZ+nIfMp@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
 <3bcfc65b-3313-4bce-b95b-845fa777275f@app.fastmail.com>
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
	protocol="application/pgp-signature"; boundary="mFje9XP3RuRgwAeC"
Content-Disposition: inline
In-Reply-To: <3bcfc65b-3313-4bce-b95b-845fa777275f@app.fastmail.com>


--mFje9XP3RuRgwAeC
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 02:04:26PM +0100, Ard Biesheuvel wrote:
>=20
>=20
> On Fri, 11 Dec 2026, at 13:35, Saurabh Singh Sengar wrote:
> > On Fri, Dec 11, 2026 at 10:35:53AM +0100, Ard Biesheuvel wrote:
> >> On Fri, 11 Dec 2026, at 05:39, Saurabh Singh Sengar wrote:
> >> > On Thu, Dec 10, 2026 at 03:24:37PM -0800, Borislav Petkov wrote:
> >> >> On Thu, Dec 10, 2026 at 11:04:26PM +0000, Eric Biggers wrote:
> >> >> > Speeding up boot is valuable, even if it's only by a little bit (=
and
> >> >> > mainly affecting systems with huge number of CPUs).
> >> >>=20
> >> >> I don't mind at all when one is speeding up the boot, as long as it=
 is not
> >> >> a hack.
> >> >>=20
> >> >> --=20
> >> >> Regards/Gruss,
> >> >>     Boris.
> >> >>=20
> >> >> https://people.kernel.org/tglx/notes-about-netiquette
> >> >
> >> >
> >> > Thanks everyone for the feedback. I'll drop this approach.
> >> >
> >> > Ard, if you post your cpu_features_enabled() work, or convert the
> >> > x86 glue along those lines, I'm happy to test it on a 640-vCPU
> >> > Hyper-V guest and report the boot time impact.
> >> >
> >>=20
> >> I pushed the PoC branch here:
> >> https://git.kernel.org/pub/scm/linux/kernel/git/ardb/linux.git/commit/=
?h=3Dx86-crypto-alternatives
> >
> > Thanks. I tested all 9 commits on next-20261210 in a 640-vCPU Hyper-V
> > guest (AMD EPYC 9965), with the crypto libraries built in.
>=20
> Thanks.
>=20
> > I see improvement of 80 ms.
> >
>=20
> How does that compare to your results? Where are the remaining cases?

With the series I posted we see 263 ms improvement.

>=20
> > I understand this POC is only first draft and we can improve alot furth=
er,
> > extending this to other crypto initcalls, optmizing more static_call_up=
date.
> >
>=20
> I don't think there is consensus that overhauling how initcalls are organ=
ized
> is the right approach here. Using CPU features directly is an obvious win=
, as
> it gets rid of some redundancy. Beyond that, we are entering diminishing =
return
> territory and adding substantial complexity for microscopic improvements.

I can look more on your patch series but a quick review by AI suggestes:
What's left is sha256, which still calls static_call_update(), plus
sha1, sha512, crc64, crc32 and crc_t10dif, which aren't converted.

- Saurabh

--mFje9XP3RuRgwAeC
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQSOqWrMiH3/c1LKmklbHLbp+maJpgUCaxwLmAAKCRBbHLbp+maJ
pgPlAP9SN/ERSwtfY7hUqTHXecRnxjMhPikTcoZ0FG/3IrCPgAD/ed1K797bTUk4
92DgtiYczRrlAEm9IFmggkKAIYJOygw=
=7ZJ0
-----END PGP SIGNATURE-----

--mFje9XP3RuRgwAeC--
