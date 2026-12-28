Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499556;
	b=ROADwDAug2q1KDA0aX0zfiX7KLXCecAeAW7s1kFC+D7hfwDMlUXtuVpQ2AMKSF2JyfQ9
	 5D6CrIw5digVvvofwrwvPeBWAKCdoLrx6UuYbGJYGVH+VAhvFm5bL7S6jgybSKBSjbYLg
	 YEkTOQUHIUc2UrH2qCbqC/8+fNW/0SL6RiEAqxYdiR8/0sHPCGUvTXR9chbHWNNP75+Pa
	 wEY1F9m/gKkZSic72jtKC2pQe3t/3GADvyDC9L7RI6TK1AF+uirk07K6fT+e+yH9tmnlX
	 VvWPOIGxT6xCFLmIUcLikHNVHIfy89f7tKWjVqw/Ne6POURIQXLX+iGVcIS2Wu5nz+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499556;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xas/TH0po9sctbBobOJZ+lZ53WFkBsoo26+cBNhrWug=;
	b=wCyaKs6eBUkWc28yjgi/s5P+D2ozFZOO/xNXQOWButRbklaZBW2iHYT06O88CKoM4yRZ
	 FnmKfAb3AfIjspxuWXbI07sCaeRBTQEN+h+Aq4QnjlB1sc/VtfEsi4jVqbSO+p7ILjAmy
	 s/tWNO2qtCN38G3RdoEQEc8AOdAE/5/1DuPXxO1ZsdCpb7wcPv0Kt2AGUzMZZkNlj93iI
	 /nnUpG7UZJ8v6KNseGbBFurKoObMe8WJe959q/vm+E9va+qIZ9CodoNih4R6g4UlAR2hr
	 lwc54KOxIy5a24yztWnp3zeQh1lrJkkzTRB4tMc3ctVCjNkXVJ1DwcFzgbHo322ysOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OTc2ux8T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3626D606A31F;
	Mon, 28 Dec 2026 23:12:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OTc2ux8T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46C5B1F000DA;
	Mon, 28 Dec 2026 23:12:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798499555;
	bh=xas/TH0po9sctbBobOJZ+lZ53WFkBsoo26+cBNhrWug=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OTc2ux8T94xtTYXoYBIoMnQKfD7xdfGnjjzH4tgpSgKQeNBYLBbFXIiwyxl9KAZ7B
	 oP4mfVnaR3MlpLENwPYUnkBMOzf7jnAXUTPcP7gf7hBADE2u583n2/GmvydZ5kP9sU
	 de6hRtxyrFeoPodlXn2VxtBSXO4FlmaDWfN9AfcLaaSvVeF/uAGejdC3xLTdFP0nT7
	 JAuDTWHkqoDrwiPFQJ06cWzwQKBRcvDe7UVe1oGQlucgbIlRxxDqnrY05g4F34e0RY
	 dwKqS3z4plvtrIJHar/30vW3fwdiCxbkvmkAbX+muCq4wl1iLcoV9ZRqptUus8DMG1
	 FD28CGIhMNKdQ==
Date: Mon, 28 Dec 2026 15:12:28 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-s390@vger.kernel.org, Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
	linux-crypto@vger.kernel.org,
	=?us-ascii?B?PT9VVEYtOD9xP0JyZW5vPTIwTGVpdD1DMz1BM28/PQ==?= <leitao@debian.org>,
	Nayna Jain <nayna@linux.ibm.com>,
	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>,
	Harald Freudenberger <freude@linux.ibm.com>,
	Holger Dengler <dengler@linux.ibm.com>,
	Eric Biggers <ebiggers@kernel.org>
Subject: Re: [PATCH 00/40] Migrate remaining arch-optimized AES modes into
 lib/crypto/
Message-ID: <20261228231228.GL2550@sol>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
 <sashiko-outbox-290954@kernel.org>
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
In-Reply-To: <sashiko-outbox-290954@kernel.org>

On Mon, Dec 28, 2026 at 10:43:19PM +0000, sashiko-bot@kernel.org wrote:
> Sashiko has finished reviewing this 40-patch series:
> 
> - Patches 2-7, 10-12, 14, 17-20, 27-32, and 36-39: no issues found.
> - Patch 1 ("crypto: aes - Prioritize library modes over template..."): 2
>   potential issues (1 Medium, 1 Low)
> - Patch 8 ("crypto: arm64/aes-neonbs - Use 32-bit registers for..."): 1
>   potential issue (1 Low)
> - Patch 9 ("crypto: arm64/ghash-ce - Use 32-bit register for 'in..."): 1
>   potential issue (1 Low)
> - Patch 13 ("lib/crypto: arm64/aes-cbc: Migrate optimized code in..."):
>   2 potential issues (1 Medium, 1 Low)
> - Patch 15 ("lib/crypto: arm64/aes-xts: Migrate optimized code in..."):
>   1 potential issue (1 Medium)
> - Patch 16 ("lib/crypto: arm64/aes-ccm: Migrate optimized code in..."):
>   1 potential issue (1 Medium)
> - Patch 21 ("lib/crypto: arm/aes-ecb: Migrate optimized code into..."):
>   1 potential issue (1 Medium)
> - Patch 22 ("lib/crypto: arm/aes-cbc: Migrate optimized code into..."):
>   1 potential issue (1 Medium)
> - Patch 23 ("lib/crypto: arm/aes-ctr: Migrate optimized code into..."):
>   1 potential issue (1 Medium)
> - Patch 24 ("lib/crypto: arm/aes-xts: Migrate optimized code into..."):
>   2 potential issues (1 Medium, 1 Low)
> - Patch 25 ("lib/crypto: arm/gf128hash: Add 64-bit PMULL accelera..."):
>   1 potential issue (1 Low)
> - Patch 26 ("lib/crypto: arm/aes-gcm: Migrate optimized code into..."):
>   2 potential issues (1 Medium, 1 Low)
> - Patch 33 ("lib/crypto: powerpc/aes-ecb: Migrate optimized code..."): 1
>   potential issue (1 Medium)
> - Patch 34 ("lib/crypto: powerpc/aes-cbc: Migrate optimized code..."): 3
>   potential issues (1 High, 2 Medium)
> - Patch 35 ("lib/crypto: powerpc/aes-ctr: Migrate optimized code..."): 1
>   potential issue (1 Medium)
> - Patch 40 ("crypto: aes - Drop obsolete per-architecture priorit..."):
>   1 potential issue (1 Medium)
> 
> Detailed reviews have been sent as separate replies to patches 1, 8, 9,
> 13, 15, 16, 21-26, 33-35, and 40.

11 of the 21 findings are for the static algorithm priorities, which are
intentional and fix a lot of cases where drivers/crypto/ was incorrectly
overriding working and faster code.  It can be revisited if needed, but
for the already-migrated code it's been working well so far.  Sashiko
also often overlooks cases where drivers/crypto/ couldn't have been used
anyway, for various reasons like incompatible flags or algorithms.

The rest is mostly a combination of known low-impact tradeoffs and some
minor things that are worth fixing (though some belong as follow-ups).

powerpc not supporting VSX in softirq context is a pre-existing issue in
the kernel's powerpc support.

The powerpc AES-CBC alignment finding, which was the only High finding,
is the only really interesting one.  It looks to be a pre-existing bug
that affects OpenSSL too, and it's well-hidden from the tests...  If it
needs fixing, which it probably does, it will be a separate bugfix.

- Eric
