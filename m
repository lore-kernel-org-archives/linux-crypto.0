Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299296;
	b=vX7QeFxNMe5+YcftRgu6Plw8Q83SqZpqTPNApr+nE4TJ9KcynbMVyNm7rKSBQybWmXTm
	 /4o8kbg33TkIWEu8LnKlh8P0Zi5gBKpgA0rwdmeUhwFJ/FieWwPXqPfBL4RVGVzh5HLKc
	 9S/b/d2R4BbmD8Mb5K6CcL3WeB9t3mqEDGPN+nj5nugxKstCPkae00TfuO6FqQ077zDw8
	 xK98vCndE1rebbJhX9OAKHWkINsIRthe6CgbpmMEmM7QxwmHSSXAn/3bPFZeVa2zh8tMb
	 /Chtepd9+JGy/+tSu9c84P3yrGLIZogaGDxES5ldpiaMqBIobHQLSQBM9Du0dV+pP5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299296;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Subject:To:
	 References:From:Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=1RkatMwmDZqm4kVB6wA3j1zQ4l/RTo01YttVclzQHe8=;
	b=A6tp+dV4KpDoqo2DGBizzwavEEzr1Kes6olbSjbu6PIBzmqZSUTSVTu6O3IO5QamZATH
	 SJKvLCES5gf6fYkVpXSPMlDGVR5/9V/1buSSmTnXtiSpdoM0cVxwt+TRsiNMBGiEYSlcY
	 VaQMiL9rEuz12pnDJC+2z01u7JYBKSgw3qEZzVlS7G9jjD/HNvaFttsFlVPFYzq2+GBgd
	 DswBfPt/csGVC9QGFW6Om95WNQp2rK1cvbIMZbtvhJNt0+rAxTFkRM7kVC57xBD3deZnT
	 Dbza7j7udnhsxDe6DDYJakLPkMHraxMiB5LGRRXa8Mi7ysnb9RWnx4R/re+njMgXtKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=AbBuNjIy;
	arc=none smtp.remote-ip=113.46.200.221
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C60B606A322
	for <linux-crypto@vger.kernel.org>; Thu,  3 Dec 2026 12:01:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C60B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=AbBuNjIy
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=1RkatMwmDZqm4kVB6wA3j1zQ4l/RTo01YttVclzQHe8=;
	b=AbBuNjIyPFrnszgqeo/3CWOlaTY9zGI0Bee2BnPYz8lHtsLYL0Oxui6vo1eoYC2HI7lEzxbsB
	rzN+TB5SpuqDI4mZfgBlj+KZwyjfexsHMF1SrhRvqUnewALYp8kVDP0YfxwxDmGsPjtfwyDgCD2
	5m7iXT095uGP7sPaRbARvmg=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jgCqQ6D5CzRhQy
	for <linux-crypto@vger.kernel.org>; Thu,  3 Dec 2026 20:00:02 +0800 (CST)
Received: from whupemk100014.china.huawei.com (unknown [7.152.184.20])
	by mail.maildlp.com (Postfix) with ESMTPS id 495874057D
	for <linux-crypto@vger.kernel.org>; Thu,  3 Dec 2026 20:01:28 +0800 (CST)
Received: from [10.67.121.110] (10.67.121.110) by
 whupemk100014.china.huawei.com (7.152.184.20) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 20:01:27 +0800
Subject: Re: [PATCH v4] crypto: hisilicon/hpre - fix missing DH/ECDH public
 key validation
To: <linux-crypto@vger.kernel.org>
References: <20261125231929.1857637-1-rc4d5a@protonmail.com>
From: liulongfang <liulongfang@huawei.com>
Message-ID: <a7b47e38-86ae-00f2-a8d0-b5ac82c99507@huawei.com>
Date: Thu, 3 Dec 2026 20:01:26 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:60.0) Gecko/20100101
 Thunderbird/60.8.0
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261125231929.1857637-1-rc4d5a@protonmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 whupemk100014.china.huawei.com (7.152.184.20)

On 2026/11/26 7:19, Ryan Prinz wrote:
> hpre_dh_compute_value() and hpre_ecdh_compute_value() pass the peer's
> DH/ECDH public value into the hardware queue without checking it
> first. Neither hpre_hw_data_init() nor hpre_ecdh_src_data_init() do
> any validation; they only format and DMA-map the buffer.
> 
> The generic software implementations this driver falls back to do
> check it: crypto/dh.c's dh_is_pubkey_valid() rejects a DH public value
> outside [2, p-2], and crypto/ecc.c's ecc_is_pubkey_valid_partial()
> rejects an ECDH public point that is zero, out of range, or not on the
> curve. HPRE's hardware-accelerated path is the default/primary path,
> not the fallback, so the DH/ECDH value check is normally skipped
> rather than normally run.
> 
> Both algorithms are registered under their generic crypto_kpp names
> ("dh", "ecdh-nist-p192/256/384"), so any caller requesting those names
> gets this unvalidated path whenever the hardware is present.
> Two in-tree callers are affected:
> 
> - drivers/nvme/common/auth.c requests "ffdheNNNN(dh)" for NVMe-oF's
>   in-band DH-HMAC-CHAP authentication, used by both
>   drivers/nvme/host/auth.c and drivers/nvme/target/auth.c. Forcing the
>   derived session key Ks to a known value lets an attacker who holds
>   a handshake transcript perform an offline brute-force attack against
>   the pre-shared key, which is what the DH exchange is documented to
>   protect against on top of plain CHAP. With bidirectional
>   authentication enabled, an attacker can obtain a transcript by
>   connecting to the target directly and requesting it without valid
>   credentials, exposing the target's authentication key
>   (dhchap_ctrl_secret). Cryptographic soundness then relies solely on
>   the strength of the target's key.
> 
> - net/bluetooth/smp.c allocates "ecdh-nist-p256" for LE Secure
>   Connections pairing and performs no validation of the remote
>   device's public key before calling compute_shared_secret(); it
>   relies on the crypto_kpp backend. On real HPRE hardware this call
>   fails before reaching that point today, for an unrelated reason:
>   hpre_ecdh_msg_request_set() requires dst_len of 2 * key_sz for
>   compute_shared_secret() as well as generate_public_key(), while
>   compute_ecdh_secret() only ever provides key_sz. That's a
>   pre-existing bug, not something this patch depends on or fixes.
>   Once it's corrected, or for any caller unaffected by it, a peer
>   can send an invalid public key and force the resulting DHKey to
>   one of a small number of predictable values in a single pairing
>   attempt.
> 
> Fixed by validating the peer-supplied value before it reaches the
> hardware queue, in both compute_value() functions: for DH, rejecting
> any value outside [2, p-2]; for ECDH, reusing ecc_is_pubkey_valid_partial()
> after converting the raw big-endian coordinates HPRE already works
> with into the digit form that function expects.
> 
> Fixes: c8b4b477079d ("crypto: hisilicon - add HiSilicon HPRE accelerator")
> Fixes: 05e7b906aa7c ("crypto: hisilicon/hpre - add 'ECDH' algorithm")
> Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>
> ---
> v4:
>  - Giovanni pointed out (reviewing the separate QAT fix for the same
>    bug) that the [2, p-2] range check was about to exist twice,
>    byte-for-byte identical, in two different drivers. Moved it into
>    crypto_dh_pubkey_in_range() in crypto/dh_helper.c, exported via
>    dh.h, so DH backends share one implementation instead of each
>    reimplementing it. This patch now calls that shared function
>    instead of carrying its own private copy; the QAT fix has been
>    updated the same way. The ECDH check already reused a shared
>    function (ecc_is_pubkey_valid_partial()) as of v1, so that part is
>    unchanged. Depends on the separate "crypto: dh - add shared DH
>    public key range check" patch.
> 
> v3:
>  - Corrected the net/bluetooth/smp.c paragraph above: on real HPRE
>    hardware, that call fails before reaching this patch's code, for
>    an unrelated, pre-existing reason (a dst_len mismatch in
>    hpre_ecdh_msg_request_set(), not something this patch depends on
>    or fixes). No code change.
> 
> v2:
>  - Fixed a bug Sashiko's automated review found: ctx->key_sz is the
>    hardware slot width, not the curve's own coordinate size (HPRE
>    pads P-192's 24-byte coordinates into the 32-byte P-256 slot), so
>    reading ecc_swap_digits() from the start of that padded region
>    shifted every P-192 coordinate and rejected every valid P-192
>    public key, including testmgr's self-test.
>  - Fixed a second bug Sashiko's review found: ecc_alloc_point()
>    allocates with GFP_KERNEL unconditionally, which could sleep in a
>    context where CRYPTO_TFM_REQ_MAY_SLEEP is clear. Switched to a
>    stack-allocated ecc_point via ECC_POINT_INIT(), which removes the
>    allocation (and the sleep question) entirely.
>  - Fixed a third bug found during further review of the above fix:
>    for P-192, the extra bytes between the caller's half-width and the
>    curve's own 24-byte coordinate size were accepted without checking
>    they were zero. A value with non-zero content there is wider than
>    P-192's prime once it reaches the hardware at its full submitted
>    width, which is the out-of-range case this patch fixes. Now
>    rejected unless those extra bytes are zero.
>  - Resent as a new thread rather than a reply to the v1 thread.
> 
> No HiSilicon HPRE hardware was available to reproduce this. Verified
> by applying this patch to an unmodified kernel tree and building
> drivers/crypto/hisilicon/hpre/hpre_crypto.o directly (along with the
> crypto_dh_pubkey_in_range() change in crypto/dh_helper.c), confirming
> both compile and link cleanly with no new warnings or errors. The DH
> fix now reuses crypto_dh_pubkey_in_range() unmodified (same range-check
> logic as before, just no longer a private copy); a standalone test of
> that function exercising the boundary values 0, 1, 2, p-2, p-1 and p
> produced the expected accept/reject result, same as prior to this
> move. The ECDH fix reuses ecc_is_pubkey_valid_partial() unmodified; a
> separate standalone test confirmed its zero-padding of a
> shorter-than-full-length coordinate produces the same byte layout as
> hpre_ecdh_src_data_init()'s existing shift-based padding. A third
> standalone test confirmed the coordinate-extraction offset correctly
> accounts for curves whose coordinate size differs from the hardware
> slot width (P-192's 24-byte coordinates inside the 32-byte P-256
> slot), while P-256 and P-384 (where the two sizes already match) are
> unaffected. A fourth standalone test confirmed the gap-byte check
> rejects a crafted P-192 value with a non-zero byte outside its real
> 24-byte coordinate while still accepting both a plain 24-byte encoding
> and a caller zero-padded out to the full 32-byte slot.
> 
> AI Disclosure: An AI assistant was used to assist with the
> analysis and testing. I have verified the vulnerability, the fix, and
> the test results myself and take responsibility for this contribution,
> per Documentation/process/coding-assistants.rst.
> 
>  drivers/crypto/hisilicon/hpre/hpre_crypto.c | 124 +++++++++++++++++++++++++++
>  1 file changed, 124 insertions(+)
> 
> diff --git a/drivers/crypto/hisilicon/hpre/hpre_crypto.c b/drivers/crypto/hisilicon/hpre/hpre_crypto.c
> --- a/drivers/crypto/hisilicon/hpre/hpre_crypto.c
> +++ b/drivers/crypto/hisilicon/hpre/hpre_crypto.c
> @@ -4,6 +4,7 @@
>  #include <crypto/dh.h>
>  #include <crypto/ecc_curve.h>
>  #include <crypto/ecdh.h>
> +#include <crypto/internal/ecc.h>
>  #include <crypto/rng.h>
>  #include <crypto/internal/akcipher.h>
>  #include <crypto/internal/kpp.h>
> @@ -471,6 +472,49 @@ static int hpre_send(struct hpre_ctx *ctx, struct hpre_sqe *msg)
>  	return ret;
>  }
> 
> +static int hpre_dh_peer_pubkey_valid(struct hpre_ctx *ctx,
> +				     struct scatterlist *src,
> +				     unsigned int src_len, gfp_t gfp)
> +{
> +	unsigned int key_sz = ctx->key_sz;
> +	u8 *p_minus_1, *y;
> +	size_t copied;
> +	int i, ret = 0;
> +
> +	if (!src_len || src_len > key_sz)
> +		return -EINVAL;
> +
> +	y = kzalloc(key_sz, gfp);
> +	if (!y)
> +		return -ENOMEM;
> +
> +	copied = sg_copy_to_buffer(src, sg_nents_for_len(src, src_len),
> +				   y + (key_sz - src_len), src_len);
> +	if (copied != src_len) {
> +		ret = -EINVAL;
> +		goto free_y;
> +	}
> +
> +	p_minus_1 = kmemdup(ctx->dh.xa_p + key_sz, key_sz, gfp);
> +	if (!p_minus_1) {
> +		ret = -ENOMEM;
> +		goto free_y;
> +	}
> +
> +	for (i = key_sz - 1; i >= 0; i--) {
> +		if (p_minus_1[i]-- != 0)
> +			break;
> +	}
> +
> +	if (!crypto_dh_pubkey_in_range(y, p_minus_1, key_sz))

This fails to build on the local generic-version OS; this issue needs to be fixed:

drivers/crypto/hisilicon/hpr/hpr_crypto.c: In function 'hpr_dh_peer_pubkey_valid':
drivers/crypto/hisilicon/hpr/hpr_crypto.c:707:14: error: implicit declaration of function 'crypto_dh_pubkey_in_range' [-Werror=implicit-function-declaration]
  707 |         if (crypto_dh_pubkey_in_range(y, p_minus_1, key_sz))
      |             ~~~~~~~~~~~~~~~~~~~~~~~~


Thanks.
Longfang.


> +		ret = -EINVAL;
> +
> +	kfree(p_minus_1);
> +free_y:
> +	kfree(y);
> +	return ret;
> +}
> +
>  static int hpre_dh_compute_value(struct kpp_request *req)
>  {
>  	struct crypto_kpp *tfm = crypto_kpp_reqtfm(req);
> @@ -485,6 +529,15 @@ static int hpre_dh_compute_value(struct kpp_request *req)
>  		return ret;
> 
>  	if (req->src) {
> +		gfp_t gfp = hpre_req->flags & CRYPTO_TFM_REQ_MAY_SLEEP ?
> +			    GFP_KERNEL : GFP_ATOMIC;
> +
> +		ret = hpre_dh_peer_pubkey_valid(ctx, req->src, req->src_len, gfp);
> +		if (unlikely(ret)) {
> +			dev_err(ctx->dev, "invalid peer public key, ret = %d!\n", ret);
> +			return ret;
> +		}
> +
>  		ret = hpre_hw_data_init(hpre_req, req->src, req->src_len, 1, 1);
>  		if (unlikely(ret))
>  			goto clear_all;
> @@ -1574,6 +1627,71 @@ static int hpre_ecdh_dst_data_init(struct hpre_asym_request *hpre_req,
>  	return 0;
>  }
> 
> +static int hpre_ecdh_peer_pubkey_valid(struct hpre_ctx *ctx,
> +				       struct scatterlist *src,
> +				       unsigned int src_len)
> +{
> +	const struct ecc_curve *curve = ecc_get_curve(ctx->curve_id);
> +	unsigned int nbytes = ctx->key_sz;
> +	unsigned int half = src_len >> 1;
> +	u8 coord_buf[2 * ECC_MAX_BYTES] = { };
> +	u64 x[ECC_MAX_DIGITS], y[ECC_MAX_DIGITS];
> +	struct ecc_point pk;
> +	unsigned int cbytes;
> +	size_t copied;
> +
> +	if (!curve)
> +		return -EINVAL;
> +
> +	/* ctx->key_sz is the hardware slot width, not the curve's own
> +	 * coordinate size: HPRE pads P-192 (24-byte coordinates) out to
> +	 * the wider 32-byte P-256 slot.
> +	 */
> +	cbytes = curve->g.ndigits << ECC_DIGITS_TO_BYTES_SHIFT;
> +	if (cbytes > nbytes)
> +		return -EINVAL;
> +
> +	/*
> +	 * Src_data is gx and gy concatenated, each zero-padded up to
> +	 * nbytes, matching the convention hpre_ecdh_src_data_init() uses
> +	 * for the hardware submission path.
> +	 */
> +	if (!half || half > nbytes || 2 * nbytes > sizeof(coord_buf))
> +		return -EINVAL;
> +
> +	copied = sg_pcopy_to_buffer(src, sg_nents_for_len(src, src_len),
> +				    coord_buf + (nbytes - half), half, 0);
> +	if (copied != half)
> +		return -EINVAL;
> +
> +	copied = sg_pcopy_to_buffer(src, sg_nents_for_len(src, src_len),
> +				    coord_buf + nbytes + (nbytes - half),
> +				    half, half);
> +	if (copied != half)
> +		return -EINVAL;
> +
> +	/*
> +	 * If half is wider than the curve's own coordinate size (only
> +	 * possible for P-192 inside the wider P-256 slot), the extra
> +	 * leading bytes of each half must be zero, or this isn't a
> +	 * value this curve can represent.
> +	 */
> +	if (half > cbytes &&
> +	    (memchr_inv(coord_buf + (nbytes - half), 0, half - cbytes) ||
> +	     memchr_inv(coord_buf + nbytes + (nbytes - half), 0, half - cbytes)))
> +		return -EINVAL;
> +
> +	/*
> +	 * Extract each coordinate's cbytes-wide value from the end of
> +	 * its nbytes-wide zero-padded region.
> +	 */
> +	ecc_swap_digits(coord_buf + (nbytes - cbytes), x, curve->g.ndigits);
> +	ecc_swap_digits(coord_buf + nbytes + (nbytes - cbytes), y, curve->g.ndigits);
> +	pk = ECC_POINT_INIT(x, y, curve->g.ndigits);
> +
> +	return ecc_is_pubkey_valid_partial(curve, &pk);
> +}
> +
>  static int hpre_ecdh_compute_value(struct kpp_request *req)
>  {
>  	struct crypto_kpp *tfm = crypto_kpp_reqtfm(req);
> @@ -1591,6 +1709,12 @@ static int hpre_ecdh_compute_value(struct kpp_request *req)
>  	}
> 
>  	if (req->src) {
> +		ret = hpre_ecdh_peer_pubkey_valid(ctx, req->src, req->src_len);
> +		if (unlikely(ret)) {
> +			dev_err(dev, "invalid peer public key, ret = %d!\n", ret);
> +			return ret;
> +		}
> +
>  		ret = hpre_ecdh_src_data_init(hpre_req, req->src, req->src_len);
>  		if (unlikely(ret)) {
>  			dev_err(dev, "failed to init src data, ret = %d!\n", ret);
> 
