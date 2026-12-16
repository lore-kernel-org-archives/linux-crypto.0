Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452976;
	b=hsH/hJ6Dv/Ax04NQxHiLvecA/JPHwR0R/X6a0SSCXjqA1ICrjHfUikx/bIzqN/yG2vwF
	 3mvDQQ8pWQLgCm0+Tarzp+2hEvErXOg0YuI7340OnpKDBEbjQxGiVrGH8LGmmWVpUux/+
	 +GRHJw0rZR8cbgEBtYK1dFmIDk7R+huXnHMWIWR/Uv88XLq05x8ebEBEwYDI4mcsNoyno
	 sChOsEtj+vWQwQ0jwkDYoYPWY7UMMvJWnM/aFoNcpPRI/AEPxGtWKT0wVrlwUTTx6i2GO
	 5/zxQ5jhkj5NR09mbdQ7i3zSW6Ylp/kswKomo8nYP/JYLjyjmkqORlBxh1Ozd21qSqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452976;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SZwLwymKrt8syu2blcz6NkKMXWkNIASwmLwJMrAXJuI=;
	b=1n0MyGxgcs/93k/6U0DgIZvaKYV+AhWP1rRvxkQ780m7cGvyl3GH+faZ9FBt/OqwLtPk
	 NQJjH52z+RTh3v/J8llY4iffmIokMc0YBH++8087iKQRa3o6vsXJMMvSC/lTX9t2kmd0K
	 T3YB1a+p2T/alpqXn1S31niO2sBxOqhw4iim/scwPivUbsOs5v8Unbx8TYg34xmfemOpc
	 A9Hd1q4V2zHXnDxexwOrw7oobfqqhaJRA899VkXP0sgVAp9yyuKbX+2J8s7Mbdag6TfIS
	 KUHAsBv3w71dkor51lNPsKioL0KmMxkPwUT0WTDTOBjpPS0dpZmBFh+7DtoLUi9zTnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bqV4zNGD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D046606A32F;
	Wed, 16 Dec 2026 20:29:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bqV4zNGD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 103701F00936;
	Wed, 16 Dec 2026 20:29:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797452976;
	bh=SZwLwymKrt8syu2blcz6NkKMXWkNIASwmLwJMrAXJuI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bqV4zNGD114M9ZZmh4yTv+2iWRVghpd/bugAkBZQN3e9GwbWUJpxf5US5l+7I17E9
	 HSxawiA1aLDya2Uu3deStP2PF0ZoQ/UtOTQ+K1idZscCxO4467868u6RpqDKIRIogL
	 1blGApmAF9P+KjayspBqvR5rtw3DkxqnW1syeP7at7QW00d4bALci9k9isQfJNrZWk
	 TAoo4lWWq9tFKKzOHARwA3wwb3mWyJ1uUTuFzGWQpBM4G2jwZKhe4xbXwKVjy8NZpQ
	 scOPwoRMgSQzr2KAHH7LfKCTcND2WdebZF8jeTM+A1HiwO2Otczt0AW6Hx3qhZUm3U
	 Mx/liXGU4mrzg==
Date: Wed, 16 Dec 2026 12:29:33 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Lukas Beckmann <lbckmnn@mailbox.org>
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>,
	Ard Biesheuvel <ardb@kernel.org>, linux-crypto@vger.kernel.org,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-rt-devel@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH 0/2] lib/crypto: x86/sha2: Limit FPU sections to 4 KiB
Message-ID: <20261216202933.GH2008@quark>
References: <20261213-b4-x86-sha-fpu-chunking-v1-0-2e5de73b7e92@mailbox.org>
 <20261213184619.GA2106@sol>
 <ax-nJgz1ks7sE82U@lukas-arch>
 <20261215045227.GD2830@sol>
 <ayLyRL5HNlMXFzGn@lukas-arch>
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
In-Reply-To: <ayLyRL5HNlMXFzGn@lukas-arch>

On Wed, Dec 16, 2026 at 09:19:16PM +0100, Lukas Beckmann wrote:
> Alright, thanks!
> 
> I noticed that you also added yielding to CRC, so I searched with an LLM
> for similar cases. SHA1 and SM3 are currently unbounded.
> 
> However, I could not find a "realistic" call path which passes large
> data as with SHA2.
> 
> Do you want patches for these as well for consistency? 

I think so.  We try to avoid inconsistencies between the different
algorithms' APIs.

And in any case, the more of this chunking logic we add, the more it
seems like it has to be there (even for functions where no in-kernel
caller currently needs it).  That will result in LLMs reporting the
inconsistency more often and people seeing patches for it anyway.  So we
might as well get it out of the way.

SHA1 and SM3 are not the only ones remaining, but those two would be a
logical next step.

Thanks,

- Eric
