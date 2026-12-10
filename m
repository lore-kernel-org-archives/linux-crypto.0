Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928181;
	b=RaFgF/05PcVmqWl/jjpulDPnkMB66uSGWk6RQ98nWM+hSMSMc0320MIi4kyE+uiXZIb1
	 CrKz/jp/rEiGrdxgL8VDpOTUwui73M5DVY4C/1HEB7Ueu7vogf3bpWMbBzEun+ZXJtC8y
	 mAVHYY5cA3iR44SE+8n0CtyWhkxUI/9VVqamtcyPnTkvozZto51fI2PvbhbB4cRbbaBRh
	 YdGOM+A7MjT6/IvvT4Vc2yWzuuDFSg7zCOtFfD6lIqaGLzpX32jXUVU10XI1TaDmMytAS
	 Rw3uesYVZmsRSzzvFrDJc2rukGZWbj1Sgxk+MARPFo9Vq4MeHX3CQu63nEyrxUfxjTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928181;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7zJlc9rLl7/NjVvpfnsN/SCmHRo1eWmxe2geRuR1qho=;
	b=F8hw+jmxJTTmpO7TXzp+JTDULSwKk5bY6SnK01537zhL1pJv+xKzTuiG+KyA0tQXEvoL
	 YsIkuHqlSKdq/eHYRQYUJVGqVymPGQVpkfBWHU6QCNpj4IeqwMnDpHdmAZh430hWmT6TF
	 y7s7D/US9l5Jdq94JjbzcVkV6OxFUdfvaaEXDC3mx9y0tu99e75bn30VqKQzgdxixe87y
	 2R6/KMN+UG5SNotJUNXNrkXQJvYB3Unu1eLdvYXfJFBgmzgoiRJyudDoNcuE2q3E/k/Uw
	 ilA6zExawE+zhkTuGclSFGeqtRCmcunwYFFYj5uSClJkohta4bCtozn2Qd/7bxOHVfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XrNusXW7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE14606A31D;
	Thu, 10 Dec 2026 18:43:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XrNusXW7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B40821F00A10;
	Thu, 10 Dec 2026 18:43:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928181;
	bh=7zJlc9rLl7/NjVvpfnsN/SCmHRo1eWmxe2geRuR1qho=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XrNusXW7zDTcGCwRhLwGKn80aeP4OtSfNUzHsKmH50qpWxTFSZr8KZTHx7J5l/VEI
	 nRtNnwCq/wDdwZlIzrPS8QZ6nmLOIB7F3Mmm7XM5xIPaMIi81UdkixdHRm2WNP7C+x
	 1l9EV+Dt+eo1oPwcyxm7wiRUm5a81CSuaH8Srjt9eaUwhhMMcBE0nZw7cG12VaQX7Y
	 5Jh2Mk3ybJ7QoZj2N4lGBNIl19hlaMEt4Tx0NqsRjWh54DzZ1Hs3u4plNmvqzaUUJC
	 SnzcqtucmVgN+w9/7B/DVXY80McJaI1agI+1C9pHl2PtlPV2Q+QpZtWf16G+tSoa56
	 24zsgmBBiCvAA==
Date: Thu, 10 Dec 2026 18:42:59 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: James Burton <jamesburton@meta.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>, davem@davemloft.net,
	dhowells@redhat.com, jarkko@kernel.org,
	linux-crypto@vger.kernel.org, keyrings@vger.kernel.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/1] crypto: af_alg: Require Read permission for keys
 used by hashes
Message-ID: <20261210184259.GB1623288@google.com>
References: <20261210160103.2981813-1-jamesburton@meta.com>
 <20261210160103.2981813-2-jamesburton@meta.com>
 <sashiko-outbox-261588@kernel.org>
 <20261210164433.EB2A9315117A0@devvm45918.cco0.facebook.com>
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
In-Reply-To: <20261210164433.EB2A9315117A0@devvm45918.cco0.facebook.com>

On Thu, Dec 10, 2026 at 08:44:33AM -0800, James Burton wrote:
> Agreed. Requiring Read and user keys on every hash socket breaks the
> documented use of ALG_SET_KEY_BY_KEY_SERIAL for MACs with logon,
> encrypted and trusted keys. A logon key is meant to be usable without
> being readable, so hmac() with an unreadable key is intended
> behaviour, not a leak. I withdraw the v2 hash-socket rule.
> 
> What remains is narrower: keying an invertible keyed hash from a key
> the caller cannot read returns the key. On 6.12 stable that is ghash
> (and polyval); I first saw it on a Debian 13 kernel. On current
> mainline those are gone, and the seed-keyed checksums (crc32, crc32c,
> xxhash64, all CRYPTO_ALG_OPTIONAL_KEY) are already outside the default
> hash allowlist, leaving only af_alg_restrict=0 and AEAD templates that
> wrap such a hash through crypto_grab_ahash(), as the review notes.
> 
> Proposed v3, for comment:
> 
> - keep KEY_NEED_SEARCH and all four key types for every socket type;
> - in alg_setkey_by_key_serial(), for a hash socket whose caller does
>   not also hold Read on the key, refuse algorithms whose output can
>   reveal the key: anything with CRYPTO_ALG_OPTIONAL_KEY set, plus
>   ghash/polyval by name (they carry no distinguishing flag);
> - leave callers who hold Read untouched; they can read the key anyway;
> - handle the AEAD wrapper case the same way on the aead socket, or
>   leave it for a follow-up if you want this patch kept to the hash
>   path.
> 
> If you prefer the check at the algorithm level (a flag for universal
> hashes, or a hash_allowlist entry in stable), I will do that instead.
> The stable backport is the case that matters.

FWIW, I pointed this issue out in the original code review in 2019
(https://lore.kernel.org/linux-crypto/20190525031028.GA18491@sol.localdomain/)
but it just got brushed aside.  So here we are again.

It's probably time to backport af_alg_restrict to LTS, which will help
with quite a few of these issues as it would block ghash, polyval,
essiv, seqiv, authencesn, etc.
(https://lore.kernel.org/linux-crypto/20261210011930.3397-1-z2ad0nam@gmail.com/
is another ongoing one.)

The logon keys are just broken by design though, since they have no
usage restrictions on them and by definition can be used with any
algorithm.  So while restricting the algorithms helps, I don't think
that hole can ever be properly closed.  In general the right fix is to
just not use the keyrings, as they do not have useful properties.

- Eric
