Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837441;
	b=vGAQCilFCVuW1pbrGuTYSoZk4vOF2O3+0iEwVySxgSwtZFv4MNz6ZeV5uPvAMj/EF7xw
	 PQllgIm+46lnLb73fGueNfa2hK14H7oBlOqmkm4CBBhZVrjJWKOv7Z0vZJEivlKTBcb/4
	 9jt3R0bt67fPo+dlR9Nqi3GW5KiQ0+l4bz5fM09zpvGtmheDOZqNpKL/uKi9tJu8KaqVO
	 fGDsVA+CNiJ6iQDZpcwbmLFlUe1TJcozdw7qv3TxLbS/xHv0/tNqCnwP+TAjhBFMS2ola
	 Pl2gYr6HwQHGSO4bBJTCuIatUDElErLa2zij3/rBELgA7JTg1Hf/FqiCIJAAlWZz5tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837441;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XCAi5zSo0h3ek/PM5QAbNGtfuUZmIX1Ua+lt/+2aiNs=;
	b=e8lWg7zT1NrwGGUN8mcDqnTjPNJfzJ19OBpLOnzmTKlgfQXpEKWc2nrR4VipGDCpbSrY
	 DK9Am+V/CgkDbngC6hpM2McUVODVDaoP3xYPSLD4Apgp1WInhUOkLKRXZC8W8bJJYjDx8
	 jj++gQqeL66aQuTz0oA6pSGIQc3FhGW6FHWY6v3jODXGu1YQTlN9x49YKuYDwYiIjQPzX
	 eRP0drX1hjeCY5bQ8ZBtdBx6Pi5Ir6TumYN3kMZ4KuZ/nBCWnvccE/RxkVbU4LM6Kku+d
	 +PmeOhRtDHp7or/xYULbrYRNZvbIvh2IJ4LJHrl1N/Oyg6HJ7MBO4/9uVcgw7bnJrQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2ZLSRjz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE7B606A31D
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 17:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2ZLSRjz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB8281F00936;
	Wed,  9 Dec 2026 17:30:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837440;
	bh=XCAi5zSo0h3ek/PM5QAbNGtfuUZmIX1Ua+lt/+2aiNs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=W2ZLSRjzSCS+4wbGNsIaAWkbZmY0UgNxop+PMVGp+lbXmnlxnmcjzFkcE+XvMUAHS
	 t80uEisQFm9ojKHkyLe409kIPPYHTrLvzA47lwlXMQRjkpoljTn7kRd30tRnGmO0wz
	 5qvDB5jze3d1XfUHX4rmZ/OgG31FpTmxi5FI76nlAE9hbWTZ2urhoXxxfM5nDeZb+Z
	 kY+/c/f6hyD7/Neayy6nhdnio/32VzIvJU7yzBK1tSSg2Esy1ZEACtrOuXtPWgvEbB
	 GeDlELRuXi+h9H1DoVIO3IRpl1dy9XFfIgYpdbaajMDz7kdYe1sVml7HIBFfLiP3xd
	 CgKmbQLuUWy4w==
Date: Wed, 9 Dec 2026 09:30:39 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Forest Huang <foresthhys@163.com>
Cc: herbert@gondor.apana.org.au, "David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org
Subject: Re: [PATCH] crypto: aes: honor continuation flag for XTS
Message-ID: <20261209173039.GA1986@sol>
References: <20261209170407.632979-1-foresthhys@163.com>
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
In-Reply-To: <20261209170407.632979-1-foresthhys@163.com>

On Thu, Dec 10, 2026 at 01:04:07AM +0800, Forest Huang wrote:
> AF_ALG marks continuation skcipher requests with
> CRYPTO_SKCIPHER_REQ_CONT. The AES-XTS frontend never reads that flag:
> both the fast path and nonlinear helper pass a hard-coded false
> continuation argument to the XTS library. The second AES block is
> therefore encrypted with the initial tweak instead of the tweak advanced
> from the previous continuation block.
[...]
> Fixes: 94efa0c9fb36 ("crypto: aes - Add XTS support using library")
> Signed-off-by: Forest Huang <foresthhys@163.com>

The Fixes commit is not correct, nor is this fix complete.  No
"xts(aes)" implementation in the kernel has *ever* honored
CRYPTO_SKCIPHER_REQ_CONT.  That commit simply continued the pre-existing
behavior.

The problem here is really crypto_skcipher and AF_ALG trying to pretend
like continuations are supported in a generic way in those APIs, when
it's never really been supported for anything other than ECB, CBC, and
CTR (though even those have frequently been broken).  Those APIs should
reject continuation requests for algorithms that do not support them.

And yes, the new AES-XTS library does support continuation.  But that
capability does not need to be carried through to crypto_skcipher unless
there is actually a use case.

(Side note: The commit message is also much too long.)

- Eric
