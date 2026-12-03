Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269260;
	b=Lo47oHGxpxY9TuUVzHS3wgZMI3kPdYUb4/Cxsu9FzUbWsQx9slpicBSdi+e56WZZ7LxK
	 SqYPWf7SM8E8kXZolG+/bIvGazc+SY4SenoBVpI5p1wXzFN0NimKmAEmGWf8KX3SVRWOJ
	 tRg+sEdtthreVPFd/xHXhGjSSVApBqBUc5seseP/4I/pugjDoNwa/nUGKwXh0h5LPqwb5
	 4Q5i1GmgRA8Soe5NH5/Dp8Slq41TDns+Z6x84NY4jJFSkumSR1ZUtt6KOAbOcLEfjrQh8
	 sZqUWPHYnFSkHM3ez7BcHgnSqoBkIm22QR9TTNNvsMMN8S9FkmYb7lbbBNFPNniV+Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269260;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=A3T4F8DOsHtGwlEudUjknGt/j1TMYS7Zo7e12f8r7KE=;
	b=FLjnYFyoLuqmwrni1RL9UbQpb5oFEkPzXgHI8InzkLs0cIITnBWOpaKBD1W7w5dQwsE1
	 tjmfV0/HHc76+kj0DtOWDdUvd2GieGEyZUOIe3LigGM87czJrF9z9UsOCCR/6yMpRPjHx
	 j74JYKxyaHmAnzmlPmKg8Tj87biQPPskRHE6ROe0Le3iKiGAjWFqfhO7y387jQrYEXIFb
	 mS3HEz/6mtiOMU+8SYqAhEJERZ9HXh8OzUt/xaJ4yxkAQO4YpL4Ew/ypZYlCxYIiLPKTf
	 BmDzmqCPWyWZpdY6PyyYyt3WnMoWCyCdM3RDNuMy7Xs+SVk8PeljTFrxVEalxdmUf6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aaveIaCY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82391606A322;
	Thu,  3 Dec 2026 03:41:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aaveIaCY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CE421F00896;
	Thu,  3 Dec 2026 03:40:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269260;
	bh=A3T4F8DOsHtGwlEudUjknGt/j1TMYS7Zo7e12f8r7KE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aaveIaCYEFoqXx0i9juhbzUqLavHzQZhQ/8m4cqerg2Ptb6/oiJ+ZoRiFUoW30vPL
	 i1cdOYXAM60FLrg/IlfFfybdebxBethKqvKVetmHNYA159TR/G1Vhawn+vqJXZhLaD
	 JazYH/q9K1mhqT0p/aUeqO6KeXq144YmkoxaoCt5GUXeGzAdH70OYwUyQ7nt5omvQJ
	 lUtJzAedHpt7arDBNJzd1QYIO+v/yeEPHQZrmzEZKuhVTy609PoAjymLhGQu9WIcDS
	 5Ff7ifTBya09dJVBaVCDLdaTP5cNU1gpNGOfIeSOwop1TmNqBd9d4BmViWBmRW9psr
	 CotfnuUeY0jyw==
Date: Thu, 3 Dec 2026 03:40:57 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Hong In-su <his1415@pribit.com>
Cc: steffen.klassert@secunet.com, antony@phenome.org,
	herbert@gondor.apana.org.au, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	horms@kernel.org, sd@queasysnail.net, andrew+netdev@lunn.ch,
	csh0052@gmail.com, oss-drivers@corigine.com,
	linux-crypto@vger.kernel.org, netdev@vger.kernel.org,
	ipsec@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ipsec-next v4 0/4] xfrm: add ARIA CBC, CTR and GCM support
Message-ID: <20261203034057.GG338490@google.com>
References: <aw_YINcm2NPEPSl4@gauss4>
 <20261203023448.64310-1-his1415@pribit.com>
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
In-Reply-To: <20261203023448.64310-1-his1415@pribit.com>

On Thu, Dec 03, 2026 at 02:34:48AM +0000, Hong In-su wrote:
> To verify this, I tested ARIA-CBC ESP tunnel communication
> with HMAC-SHA256 on Linux 6.8 with the corresponding XFRM
> algorithm descriptor backported, using only iproute2 commands
> without an IKE daemon.

Interestingly, this proposal still depends on SHA-256, which is a NIST
algorithm.

Considering that, there shouldn't be any blocker to choosing AES for the
cipher.

Though even if it turns out this was an accident and you actually would
like to avoid NIST algorithms entirely, the kernel is already
well-covered there too, due to the ChaCha20Poly1305 support.

- Eric
