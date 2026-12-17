Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509630;
	b=QaBUTbClLSbwfSefzB7VahCA0aOYOAB2bevtsd3CyMxt18tSOLcpYnk3D/AMN9mAsPyx
	 LGQi3HTKzV6u0YoXC/6z3azX2CHKkcBOxUcM8wgqN6nsvZoD8E4At5iJQw0g3QseAiRIQ
	 EFfaeKsSR54PI3dTHru8jPPup3Oa20tJmscvRWSmQsu7L06ksUgodac4SCA1JCbLHzQZ2
	 p+gjA61Bp5qdfjv6QF+FhHlxYxfe6ZP2aupH7bHXCUjBFeizumdTaC1OeE3EC74HHmPGZ
	 5/F+CZjPj7DT8POJgFocZSoGEAWWUemUkqk/tOgNMNkm5GDaUK0zrZNyqZ/7vv6Pu1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509630;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=sf36DZ/ux+eL6EK7Ew7Pt0fjhsVY+kZMF7CdJ5OxsN4=;
	b=vvIy4iQm9HmLKmqm8uXs60LxUZIYf/c+Sc8a5vMmfOoxhMJSHWuGsz7e8EEw1id5HBS9
	 mBaUisZC1Yf2DNji5pDRDPwTr7+aBlyodsRDGZZj16u8XSY4PYTeBBnbgmTpSY+XfcNzo
	 jLVmTh9wzp4fOCjzOu98hBzWD6py4clnmB0sUcPvJ1SaPxOgq8+n6wKDDjS/0fNd8HfRq
	 WFJZihr27x/que/2DknsSiuruF0egVBUpoOniZAbqRe4OdhcEVENC8yX8rAzXPver7hve
	 GO6+82X9rzRzICd/x4FlvqQ0Ozc11bEDcDTBwE4277aGcWqXVrhnkUrZcfAGBV+waqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=jNDWci1Z;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A64B6606A329
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 12:13:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A64B6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=jNDWci1Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=sf36DZ/ux+eL6EK7Ew7Pt0fjhsVY+kZMF7CdJ5OxsN4=; 
	b=jNDWci1Zx3RuoySDOzE2CEhvOPhfXXjTeoJzgDIXX1VfmwBHR5mXf/hVZXy2otQ4W91AtJs4at5
	Kd083oIVQ+7CJZacIO+NkpeXn4AVZWU40uK8WA0LUx/pbs4mGWQ50ju6wHH4cta5oKuiHxtNRWZ/C
	O7CGGDPXk318Nocn0wUOZau9ntkCfbEAEhRP83SbROmE3i54sLMvmoc9Sd16VDbYYwh9e+SVZ7g9D
	lz2NQNt/IBebclgHgo4veIjL8JmMKONHAJhrTx0fLykfdRqbUfDLW7eeloJ+I4e55gBNqjhM9TB36
	0vbE7vZYeS500KqSRDGbIrVKnOEViGBBco6A==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xeAMj-0000000AK4s-4BJD;
	Thu, 17 Dec 2026 20:13:47 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 20:13:45 +0800
Date: Thu, 17 Dec 2026 20:13:45 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Sanghyun Park <z2ad0nam@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org
Subject: Re: [PATCH v2] crypto: geniv - copy the IV to dst for out-of-place
 decryption
Message-ID: <ayPR-Qx1mEbWZfcW@gondor.apana.org.au>
References: <20261210011930.3397-1-z2ad0nam@gmail.com>
 <20261210031103.5032-1-z2ad0nam@gmail.com>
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
In-Reply-To: <20261210031103.5032-1-z2ad0nam@gmail.com>

On Thu, Dec 10, 2026 at 12:11:03PM +0900, Sanghyun Park wrote:
> seqiv_aead_decrypt() and echainiv_decrypt() pass the IV to the child
> AEAD as part of the associated data, so the child never writes
> dst[assoclen, assoclen + ivsize). For an out-of-place request nothing
> else writes these bytes either, although they are part of the output.
> 
> Since commit a664bf3d603d ("crypto: algif_aead - Revert to operating
> out-of-place") algif_aead decrypts out of place and copies only the
> associated data to dst, and recvmsg() returns the unwritten IV slot to
> user space. When the result is received with splice(), dst is a page
> allocated by copy_splice_read() without __GFP_ZERO, so each request
> returns ivsize bytes of the page's previous contents. With
> init_on_alloc=1 these bytes are zero.
> 
> Copy the IV to dst for out-of-place requests. dst only has to hold
> assoclen + cryptlen - authsize bytes, so make echainiv_decrypt() reject
> requests shorter than the IV plus the tag before the copy, as
> seqiv_aead_decrypt() already does. The child failed such requests with
> -EINVAL before.
> 
> Before v7.3 any user can bind these templates through AF_ALG. Since
> then they can only be bound with crypto.af_alg_restrict=0.
> 
> The problem was found, and this change and its tests were prepared,
> with the help of an AI coding assistant (Claude).
> 
> Fixes: a664bf3d603d ("crypto: algif_aead - Revert to operating out-of-place")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
> ---
> Changes in v2:
> - echainiv_decrypt(): reject requests shorter than the IV plus the tag
>   before copying the IV to dst, as seqiv_aead_decrypt() does. v1 wrote
>   past the end of dst for such requests.
> - Kept the Fixes tag: the IV slot is returned to callers only since
>   a664bf3d603d.
> - v1: https://lore.kernel.org/linux-crypto/20261210011930.3397-1-z2ad0nam@gmail.com/
> 
> Tested in QEMU on x86_64 with KASAN, on v6.18.67 as an unprivileged
> user and on mainline b83b037f934e as root with
> crypto.af_alg_restrict=0. With this patch the IV slot held the IV in
> every round when the result was received with splice(), and echainiv
> and seqiv requests with cryptlen below ivsize + authsize failed with
> -EINVAL as they do without it, with no KASAN reports. Other stable
> series were not tested.
> 
>  crypto/echainiv.c | 9 ++++++++-
>  crypto/seqiv.c    | 7 +++++++
>  2 files changed, 15 insertions(+), 1 deletion(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
