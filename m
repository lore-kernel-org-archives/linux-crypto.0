Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943869;
	b=K5OkAUg+Zfd9ibjdJRZ7C5mPFU6vC8UVu5+mkQsm85BaSv77KUyfxBj+exb80cW59M3k
	 6nvfH7GSTBOwSS8/4flqvz3e4jkRLZJMMnx3TN4qI+TLvv4/XADJClRKWvFRY/OHiGChh
	 T8cmfWfLTBGDfOOTUfrvaPMy+ucgzND6xHFccJo3qXxICVZhWgXxUDm3oGEUEZZ1cX+Oo
	 B9sTNgKelp3O5m7dFbAtvcxRTDA9wULf6IlZyiteG7/BP41NfoE5Zcefx54q18vaCoBp+
	 GlTr7srb7LAxRbHNBAuhvDVdfuquuPFuWuLNNvgrFC6RPicJXy8KMyIjz/T+igtLJxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943869;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TQZpB5Orff0/fQS67EFHdWNio9V6YFDlP1VJmyVutQ4=;
	b=tVQsjFe37yCminjYJQuEf6SR5+x54GSwJpE4gAV17OgvqYsk0IFaPzVCoxxm9XRdPnjr
	 tupQDtuMiu1wMEk7zIqCyXpakAAxEP4WMvXAKbWWzVDQ2XD6egyfeOanSb1CCL0phjcOw
	 3OHkxjHylWczaJKTjheh/FnoXCCiRoj+PgJCPDNN+metCyftvTkYDV6ImegxwV1AZoILX
	 COrZO/iKjLcQ92gGqeylWJ6WWJAvgqudaiV12BvBoHd1lvNH+DxnVu6nAzC7EYa3PitR2
	 BTtNg3b3KGFLuQVcD6J4jLe9o5BIPQ+K8gIEVldXgd2B/qbyMDwGrpsrtO5b50s7JMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mv1mVXvz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AAAE606A31A;
	Thu, 10 Dec 2026 23:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mv1mVXvz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2B2E1F0092B;
	Thu, 10 Dec 2026 23:04:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943868;
	bh=TQZpB5Orff0/fQS67EFHdWNio9V6YFDlP1VJmyVutQ4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mv1mVXvzqOrDcimuPkl0JLB1RPmCHphkPQMwj0amvWbTfc0fcYuO7MiBQwNKPMMoY
	 jKrO/6XZHIBz2u+xh5vXpq6liQiPbs5NfOcTIp+4SGcfjJySMJ1WqL1lV13TNlQ5K5
	 Y9N4KJtUbzLLKJzMvvXXvhAZEFXAkiHywINoqSASPi+vmMTnWfsLBCKlBc9uo6w3pw
	 BUGgtZi/ydm3aWNu9smIPJo7vL8/tU21UmHuszUR8U8ol3CPa5f/eQi307T6GdWFOJ
	 XKaoXfsketiOUySEvHR8Qf9fWrpqgkGu4g1rl7uQX/AcLnPGX5jJpo50tYRVnyWwy4
	 cPUaTZI+r/BHQ==
Date: Thu, 10 Dec 2026 23:04:26 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Borislav Petkov <bp@alien8.de>
Cc: Saurabh Sengar <ssengar@linux.microsoft.com>,
	Ard Biesheuvel <ardb@kernel.org>,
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
Message-ID: <20261210230426.GB1957487@google.com>
References: <20261210163806.1246348-2-ssengar@linux.microsoft.com>
 <20261210205228.GCaxsRDNMBTiH0nrga@fat_crate.local>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210205228.GCaxsRDNMBTiH0nrga@fat_crate.local>

On Thu, Dec 10, 2026 at 12:52:28PM -0800, Borislav Petkov wrote:
> On Thu, Dec 10, 2026 at 08:38:07AM -0800, Saurabh Sengar wrote:
> > With this change the library initcalls take less than 2ms, and all
> > initcalls are done 263ms earlier.
> 
> So let's hack in a weird cpu_feature initcall which probably doesn't even make
> any sense outside of x86 just to shave off some msecs for our use case. This
> looks like a patch you should keep in your trees.

Speeding up boot is valuable, even if it's only by a little bit (and
mainly affecting systems with huge number of CPUs).

But yes, the complexity of having these initcall levels be a per-arch
thing (instead of just always subsys_initcall as it currently is) isn't
great.  And the picture of whether these initcalls can be early_initcall
indeed seems to be mixed.  It looks like it would work on:

    * loongarch
    * mips
    * powerpc
    * riscv
    * sparc
    * x86

But not on:

    * arm (vfp_init() hasn't run yet, HWCAP_NEON not set yet)
    * arm64 (setup_system_features() hasn't run yet, elf_hwcap is 0)
    * s390 (setup_hwcaps() hasn't run yet)

- Eric
