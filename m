Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754431;
	b=Xo8evVy77MlDGIYA1DHLVLDsPY93BEKv2JqvxNmvQStWBuuYBMIsHzoetMSLiSb2LOvS
	 KslenYi28kDUqI6zAbzRlPbvZvVZCsWgK/0LneD/YDScPNK6psFFFyeOHTO/efZS2Srxr
	 zUNjhhv1J+wyYOCMP+ei8a7ZfW2ocvBZ9buKGrIpAh1aGKiqYn/h51iKL4hHLmOmPPUNS
	 tP/A98c/j+NntMoJyFe042eKy3d3x3temFMQTeP9Dszo6ynWnRFvAtzOn3Xk6/1Qb/L+G
	 4RDmaszuwmDudxcKkeb1LwXFcsNTxwPvuEgetj42OVLOsL1re++0WnOJFLfpZTpotRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754431;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wYeKRtAAaJbM+l0jCH2zJCq92U42u60Z2izHEqw0olg=;
	b=gA4TyRRyxj7mQ8KmjbyoNVd6nWs/9/x0avFFKEuvgYH0R7M9HycoETqWLhL2UWtS6lSP
	 JDKLC8FWD9XsfghPMF+SB+SunEapLgnBLBV+QnT+S1IEVW75itAE4oF3Bt63w2rdSPGot
	 qGFxFgp77EA/XJ0z+v6aOfhh1/os/L4ZEHLAsKCURn+1BJz9YL6N/ClJuLU+OZNYMnZMJ
	 vmAWbw3Il2oyUA+dJsx6xELvfo/7CvdEaTx0rH0KjwpljCF8lBLPvUVlAfvhNsANVzN0H
	 Z7pwDZkGewZsZ0cP+VLwLWHwXcw43VHE9QTxOU8C6q2qeVhQXtj9yMk2DNRxeiIPIhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jrYcGfOt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3E2A606A686;
	Tue,  8 Dec 2026 18:27:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jrYcGfOt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F35A1F0092B;
	Tue,  8 Dec 2026 18:27:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796754430;
	bh=wYeKRtAAaJbM+l0jCH2zJCq92U42u60Z2izHEqw0olg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jrYcGfOtV1VEk9mBg0HK/XxGGcG1/+WiyJY7fWJKw7Qqcki/fIhGycbr4YRpdPSkx
	 altLRDQZ/YUKe79A4V+7xYcDiYo1kIdATuuAZlFEXqpn3be8gEv0B3h6QQghsjWVxP
	 DKMBlXVFCSUNSyFiixNW5WB5piIrDBn3dL+8gxSOEHgIDwy0KlyvuIPy5z/cEQweQ6
	 dPv11LhId3JgR3Lf9C0NCw6kr8osu8Mf/WqGu7AERGVGrFiKUbVnHTQQh5Ra7RjwPj
	 wC4kFMsqCEQznM+I8xlotSVlXwtDSUOIIIHPBNgbI913rJdK7+PIXUmUXT0dmjXMes
	 o7O7ZStxST+aA==
Date: Tue, 8 Dec 2026 18:27:08 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Thomas Huth <thuth@redhat.com>
Cc: sashiko-reviews@lists.linux.dev,
	Herbert Xu <herbert@gondor.apana.org.au>,
	linux-crypto@vger.kernel.org,
	"David S. Miller" <davem@davemloft.net>
Subject: Re: [PATCH v2 2/4] crypto: fips - Add back the lost key length check
 to the hmac(sha1) algorithm
Message-ID: <20261208182708.GA2884396@google.com>
References: <20261203093316.97847-1-thuth@redhat.com>
 <20261203093316.97847-3-thuth@redhat.com>
 <sashiko-outbox-247502@kernel.org>
 <bee89fd0-c158-4c5f-ae2d-6c32fa2b51f8@redhat.com>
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
In-Reply-To: <bee89fd0-c158-4c5f-ae2d-6c32fa2b51f8@redhat.com>

On Tue, Dec 08, 2026 at 10:51:13AM +0100, Thomas Huth wrote:
> Am 03.12.26 um 10:50 schrieb sashiko-bot@kernel.org:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] crypto: per-driver FIPS check in crypto_hmac_sha1_setkey()
> >    skips HW drivers
> > --
> > 
> > commit d6b7b3a077cba610436db798132876d0dbc2035d
> > Author: Thomas Huth <thuth@redhat.com>
> > 
> > crypto: fips - Add back the lost key length check to the hmac(sha1) algorithm
> > 
> > This commit adds a FIPS minimum key length check to
> > crypto_hmac_sha1_setkey() so hmac-sha1-lib rejects keys shorter than
> > 112 bits in FIPS mode.
> > 
> > > diff --git a/crypto/sha1.c b/crypto/sha1.c
> > > index 4fbf61cf03709..83eb405f011f0 100644
> > > --- a/crypto/sha1.c
> > > +++ b/crypto/sha1.c
> > 
> > [ ... ]
> > 
> > > @@ -122,6 +123,9 @@ static int crypto_sha1_import_core(struct shash_desc *desc, const void *in)
> > >   static int crypto_hmac_sha1_setkey(struct crypto_shash *tfm,
> > >   				   const u8 *raw_key, unsigned int keylen)
> > >   {
> > > +	if (fips_hmac_keylen_disallowed(keylen))
> > > +		return -EINVAL;
> > > +
> > >   	hmac_sha1_preparekey(HMAC_SHA1_KEY(tfm), raw_key, keylen);
> > >   	return 0;
> > >   }
> > 
> > [Severity: Medium]
> > Does enforcing fips_hmac_keylen_disallowed() only in
> > crypto_hmac_sha1_setkey() break hardware hmac(sha1) drivers under
> > CONFIG_CRYPTO_SELFTESTS_FULL with fips=1?
> > 
> > In FIPS mode, generate_random_hash_testvec() fuzzes keys of 1..80 bytes
> > against hmac-sha1-lib, which now returns -EINVAL for keys under 14 bytes.
> > Hardware drivers without CRYPTO_ALG_NEED_FALLBACK (e.g., caamhash.c) accept
> > those keys, causing test_ahash_vec_cfg() to fail and alg_test() to panic.
> 
> As far as I can see, my patches restore the behavior that we had in kernels
> before 6.17, so this problem should have been there in the past already,
> shouldn't it? If so, I wonder why nobody has reported this problem in the
> past?

It apparently required booting the kernel with fips=1, loading a
hardware offload driver implementing a HMAC algorithm, *and* having
CONFIG_CRYPTO_SELFTESTS_FULL=y in the kconfig.  fips=1 and hardware
offload drivers are each their own niches, and each of those niches
tends not to bother enabling the full self-tests.  Some of the offload
drivers are not even tested or used at all.  So the intersection of all
those is quite tiny.

> > Higher-priority hardware hmac(sha1) drivers also continue to accept short
> > keys at runtime in FIPS mode.  Enforcing fips_hmac_keylen_disallowed()
> > centrally in crypto_shash_setkey() and crypto_ahash_setkey() for hmac(...)
> > algorithms would cover software, library, and hardware drivers uniformly.
> Herbert, Eric, what do you think of this suggestion? Shall I also prepare a
> patch that checks the key length in the generic crypto_shash_setkey() and
> crypto_ahash_setkey() functions? Or should we check the key length in the
> hardware drivers instead?

If your FIPS lab is fine with this patchset, let's just go with this
patchset for now.  It at least avoids adding even more overhead to
crypto_shash for algorithms that don't need it.

- Eric
