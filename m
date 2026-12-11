Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986997;
	b=0AVqjfRFxA2qPrMqwdWKvGIiMzYSVzjeuuDeQ2YZ+zSEnCNpX4wyJa5bhzlhNGitpJfI
	 bqM9E6FfsLPUdLxGHE974WdLy2qIIrzj0re7REXr+I4U+6E54tK9XZ/3vROYqGevvRsvn
	 YQT2jUdF669RSq9OSLZd3zQCt5TQJ++W7VKm4q/VRiRnK31MukZ3qQpjeVmScdErxkUUi
	 V8iw4Qn9Y9lg78oZVXwoW6iaUq+Zlpc4C+O27VDrjawfI32cNV/Ibx2jdRBft2zopQii3
	 DReQ/r0U+04VdwP0Ovqdphs/eEcAv0Me594rALN1jUJPPw4kVxULInyLNHlWG+9d5Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986997;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mwJktzkPf3mmJdJHIFBCiqNPrqjKtB49Tj0ExZdAFD0=;
	b=NH1mfGJo0tpdpl99ka11n10K9bQVus+9SBILlrzcigYQEmnzTrYoJYNHgNF6SuvUQHLH
	 bw+zfZ4yTQ7+tO35P91r8uPTsZrAMARPYfCQZXsjV4JrnXTab3YfJAa7tgcGbDFO+TpJp
	 d5wiC4/LOMihWkdc6cz5QzgnKdaxD3Zks6qq2K23z2ROS+/L/BV8XUbysxVOPFzQflpvD
	 hO1wz99gKVnbtxOaCM8zUBuhkYZ9aViJU22XmDOkht+RRqfTSYRUIh1sigpIBqxJuIe5w
	 eueyZx6MXqZd3vQzcqPLB2iFHrMKA4zYE9vBs5CExftJd8sWM6kjmCvDSwFKwd4s4vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aracoi0Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D28606A31D
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 11:03:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aracoi0Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60CDD1F0092B;
	Fri, 11 Dec 2026 11:03:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796986996;
	bh=mwJktzkPf3mmJdJHIFBCiqNPrqjKtB49Tj0ExZdAFD0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aracoi0ZDyEaw4v6WvlVaWcHmWioDOMKtG8lyQ0WGcUL9KRXpfFPn5mVSECW1Pvjb
	 PDJfNAqPpfTlWAfHqEM9XjoqgfHtFlhPnsW8whXk8GiRtufIEIt4NjJ0btopaywNYC
	 oEHzDUIXzHMKoXKGuLwyDx6UP/Fc/NCJxU8MicXXIDj2TWZY692vs0T+AETik93Nfz
	 IMSMEnzWRq4dDWcUG9wAAmQfoBZNSVZLKLKr0NHVT56+2fFOtTUrSxUd8VYOvw+ikH
	 gm4+N91KbMECF5fbiM7IkZY1IXyHzpyNiXbBTfHJVliPHS29z2iCZcq2qIoC/+B6kb
	 oV9xz2NM2hSEA==
Message-ID: <sashiko-outbox-263204@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/3] crypto: qat - fix missing DH public key
 validation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryan Prinz" <rc4d5a@protonmail.com>, "Herbert Xu" <herbert@gondor.apana.org.au>
Cc: "Giovanni Cabiddu" <giovanni.cabiddu@intel.com>, "David S . Miller" <davem@davemloft.net>, qat-linux@intel.com, linux-crypto@vger.kernel.org
In-Reply-To: <20261211101811.1378827-3-rc4d5a@protonmail.com>
References: <20261211101811.1378827-1-rc4d5a@protonmail.com>
 <20261211101811.1378827-3-rc4d5a@protonmail.com>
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
Date: Fri, 11 Dec 2026 11:03:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] crypto: qat: redundant allocs and copy in
  qat_dh_peer_pubkey_valid()
- [Low] crypto: qat: commit log misstates dh_is_pubkey_valid() FIPS
  behavior
--

commit adb5b52b9270ce9731ff3e8115fd4d00ed80be15
Author: Ryan Prinz <rc4d5a@protonmail.com>

crypto: qat - fix missing DH public key validation

This commit adds peer DH public key range validation in qat_dh_compute_valu=
e()
using crypto_dh_pubkey_in_range() so values outside [2, p-2] are rejected
before reaching the hardware queue.

> crypto/dh.c's dh_is_pubkey_valid() is the generic software check for
> this: it rejects a value outside [2, p-2], but only when FIPS mode
> is enabled, and only for callers using the software implementation.

[Severity: Low]
Is this description of dh_is_pubkey_valid() still accurate?  Since commit
594cbee0cb40 ("crypto: dh - fix missing DH public key validation on non-FIPS
kernels"), dh_is_pubkey_valid() enforces [2, p-2] unconditionally and only
gates the y^q mod p subgroup check on fips_enabled.

> diff --git a/drivers/crypto/intel/qat/qat_common/qat_asym_algs.c b/driver=
s/crypto/intel/qat/qat_common/qat_asym_algs.c
> index 77d59e977472d..e7532c66404d8 100644
> --- a/drivers/crypto/intel/qat/qat_common/qat_asym_algs.c
> +++ b/drivers/crypto/intel/qat/qat_common/qat_asym_algs.c
> @@ -216,6 +216,43 @@ static unsigned long qat_dh_fn_id(unsigned int len, =
bool g2)
>  	}
>  }
> =20
> +static int qat_dh_peer_pubkey_valid(struct qat_dh_ctx *ctx,
> +				    struct scatterlist *src,
> +				    unsigned int src_len, gfp_t flags)
> +{
> +	unsigned int p_size =3D ctx->p_size;
> +	u8 *p_minus_1, *y;
> +	int i, ret =3D 0;
> +
> +	if (!src_len || src_len > p_size)
> +		return -EINVAL;
> +
> +	y =3D kzalloc(p_size, flags);
> +	if (!y)
> +		return -ENOMEM;
> +
> +	scatterwalk_map_and_copy(y + (p_size - src_len), src, 0, src_len, 0);
> +
> +	p_minus_1 =3D kmemdup(ctx->p, p_size, flags);
> +	if (!p_minus_1) {
> +		ret =3D -ENOMEM;
> +		goto free_y;
> +	}
> +
> +	for (i =3D p_size - 1; i >=3D 0; i--) {
> +		if (p_minus_1[i]-- !=3D 0)
> +			break;
> +	}
> +
> +	if (!crypto_dh_pubkey_in_range(y, p_minus_1, p_size))
> +		ret =3D -EINVAL;
> +
> +	kfree_sensitive(p_minus_1);
> +free_y:
> +	kfree_sensitive(y);
> +	return ret;
> +}

[Severity: Medium]
Can these two per-request allocations and the extra scatterlist copy be
avoided?

qat_dh_compute_value() already prepares the contiguous p_size-byte buffer
vaddr right afterward, using sg_virt(req->src) directly with no allocation
when req->src is a single full-length scatterlist entry.

Callers like nvme_auth_gen_session_key() hit that fast path without
CRYPTO_TFM_REQ_MAY_SLEEP, so qat_algs_alloc_flags() resolves to GFP_ATOMIC.
This turns a zero-allocation path into two atomic allocations per request
with avoidable -ENOMEM failures under memory pressure.

Precomputing p - 1 once in qat_dh_set_params() under GFP_KERNEL and running
crypto_dh_pubkey_in_range() on vaddr after the existing req->src alignment
block would avoid both per-request allocations, the duplicate scatterlist
copy, and the repeated read of DMA-coherent ctx->p.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211101811.1378=
827-1-rc4d5a@protonmail.com?part=3D2
