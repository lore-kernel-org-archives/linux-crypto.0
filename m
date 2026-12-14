Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255610;
	b=p+XYAtB0/nsrGa559SWo/DZ5zCzPpsKrQWdR8DUIPJixOOUUvGDWkVV+SFVCHSmMR+1k
	 PilIdESmsD5dyknBcjJOsO2kvjLP17EnGpg7EJN0q0yPTfKD7/LYvA/qF9ureRc8JewnD
	 SQkoVjpCFsf9zuCcGhd47uSzDVG072HKuTfpuURQsbQW9POBYo1fiuGVLHYz9XmyUl2Et
	 VxOZmpvNdsfqGCx6/6fZRITZ70tFahWkLlZpXMjcmce+LhiDctC2E5nWzbts19yRUD3/9
	 xiXCX2kAoxdu3+KQBaVyj2MBm0dHMM4q1a469VJ93W1vWKVHGfT0ZsdR8fnh7df2fiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255610;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ppFTkClXwwSxOvRrKqqP+iHLkt9atnMY6f3mtlLqBwc=;
	b=HxihwV9CdgMKxz7HDbR97lK5HIVOOADsIvwRS+CiE+UdMLuNbr8NQFiaRzWj7GikF/N7
	 VKxpa8Q8QKbwZ/R7HyD38KYDs6R6/cshMkBDtvwYYF3wD/tFuH1nA+0F1dVw0R+yvDojS
	 Fljtd5Rm3GEshwUK8Tyklbp87ofapv7EBx+eybQdDLd79B56oQmKVPHIsnrWE9TPOVNjg
	 cSVpmL1GO+rIqBfGRAfXAHpnO1xfCTioulINlrkqvWprfHn5om/uNkbK/VtumnawF+qxg
	 Wm91jlGNB0xe/c16XuxUchJEa4S95Q0/ZfIws0ilmumEENH+Y6ZAz7YvQ7UzL7TJzGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQaA3pGn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DCE4606A327
	for <linux-crypto@vger.kernel.org>; Mon, 14 Dec 2026 13:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQaA3pGn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D92B51F01564;
	Mon, 14 Dec 2026 13:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255610;
	bh=ppFTkClXwwSxOvRrKqqP+iHLkt9atnMY6f3mtlLqBwc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lQaA3pGnZJk2PIlO1FTRlqN8OnEKs0RV9TSzZLOALWO58UxQxGhcQUviu6w3mLct7
	 CfkobM7L3ekQtKrIX4hMG2p3YjIiPq0OpYOoTqUhO6HDsHM11V6LHNSvfZGi8U7do3
	 m4T8dtMtio5WstfLiCQHDCqaj1w+5zB5cI5mUZFcgwhDJS/+6ir20dEciGUwMGDdqm
	 MKLr2u0lw4punx2paTyoiK8AErXD2kv0HsQsy2P1UIzk1cM/+8y490c8nCEksAbzMP
	 F0Zd705XaT1ou5fKBE7yBawAHOZSZxmgiyl/icoYi+goQ2OzbwebvuhWeUvc7EZwln
	 cAV2xtiujIyiQ==
Message-ID: <sashiko-outbox-268622@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] lib/crypto: mips: Fix Octeon SHA-512 on
 little-endian kernels
Reply-To: sashiko-reviews@lists.linux.dev
To: "Imre Kaloz" <kaloz@kernel.org>, "Eric Biggers" <ebiggers@kernel.org>
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>, "Ard Biesheuvel" <ardb@kernel.org>, "Thomas
 Bogendoerfer" <tsbogend@alpha.franken.de>, linux-crypto@vger.kernel.org
In-Reply-To: <20261214132952.11288-4-kaloz@kernel.org>
References: <20261214132952.11288-1-kaloz@kernel.org>
 <20261214132952.11288-4-kaloz@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 13:40:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] lib/crypto: mips: missing Fixes trailer for Octeon SHA-512 LE
  fix
--

commit 81482049ac1e5d083981583d26281f35382ed6cf
Author: Imre Kaloz <kaloz@kernel.org>

> lib/crypto: mips: Fix Octeon SHA-512 on little-endian kernels
>
> COP2 takes the SHA-512 message as big-endian 64-bit words, but the
> message words are passed in native byte order. Convert them, as the
> SHA-1 and SHA-256 block macros already do.
>
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>

[Severity: Low]
This fixes a bug in the Octeon SHA-512 block macros on little-endian
kernels.  Should this include:

  Fixes: da3cd5d7a703 ("crypto: octeon - add instruction definitions for SH=
A1/256/512")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214132952.1128=
8-1-kaloz@kernel.org?part=3D3
