Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021060;
	b=E+TRf2cl/krHy2AkfvJEmAQEQxE22s+zoAQ4TPfyRROg6WxxeOZBk6dmauzL6dCsMxEG
	 d417jb9tm8Q6qrmO7+zENSaqyjNc+HRDVdRcYEtfEgoVANfJDBLX/HIq41sXje2Y1gDlw
	 t2fNvbMK5lYcp2kt+EPGjaER0ZLYeoGq2Bm+b3Y8GKNAkT3QVENrm+5TcuEN0IgZIH8ec
	 5iWb+8baDcnTX+vKgNTJKvgw70jfrre9AFamzrnzNgPZDwMffQJMGUel7PIvKYbhszUXz
	 qOhgB3snJQ5Mw8B1siXhvv0pbN4xnZjWnPqxTw9zwqLcSXCommSzRQNZykcEYlnX3+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021060;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=vB24vdNiVKJpY6HbFVZ3lqAhH8FLdppuqcNZa5rUy0k=;
	b=PPtBxV8Khab4IrD4ISbsXn4DsDnsOzPa+MptSvwK0cQTYfj7GBxWobLncvzM51aBYpww
	 +j85iE/80R957BU5cuZNjJgD1D0ZvTtSL+51BJKcgPZamBN0nzWaRyburcWE2YbStQuhD
	 C4gkyU31BqWz7a/8poGjOfOMyP7CC89Hz0w+s7gvnRLcIvP8tLOniBLpKRa9KNC6ceZrg
	 pLT+1Cwq16EXMRavENbt/KpYLzoHmZ99uRLvOZ2nzfoxUbh4gdCdUHtwWI/CIUS9Pt6DE
	 fhIVg271HwqDWXFY0dqJ7Mgt6ssWnCeD6dxZnpeOT9ndx8vlF5DtY2MSYm9VNOkwwUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=dWtHGWnR;
	arc=none smtp.remote-ip=79.135.106.29
Received: from mail-10629.protonmail.ch (mail-10629.protonmail.ch [79.135.106.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D732606A31D
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 20:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D732606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=dWtHGWnR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797021058; x=1797280258;
	bh=vB24vdNiVKJpY6HbFVZ3lqAhH8FLdppuqcNZa5rUy0k=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=dWtHGWnR2gtLws3nYLog4XECJqCAj0nQQa4q9fTHUdYNEBGXyPollyJ8QIFklPXSH
	 OwEwt88hE9Ms9gtbrOWaXYqNkhorY2ur3BN0RuOR9DzsnTV8w41PyRrpqm4wl9UePF
	 OTOPrI7SUp3lR5PfGhnukqY/Fh0qIhei47G3dN3xSERbsFszOplKyUc2gHQE1P9vTn
	 G8x/0IVcY8DolqUsbAuwQ4I9YqoFhlhiZnGzmCG7IBJVddm2vUhS4CODJf8bZ2nvlT
	 fC/J7AW9LllikYAqdDxUD2caBYDmiTr2aghnvi3A9GEj1mKwkPDgbL1XcZf2Uxdo73
	 3k1ChMv76sbfA==
Date: Fri, 11 Dec 2026 20:30:53 +0000
To: Herbert Xu <herbert@gondor.apana.org.au>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Zhiqi Song <songzhiqi1@huawei.com>, Longfang Liu <liulongfang@huawei.com>, "David S . Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, Ryan Prinz <rc4d5a@protonmail.com>
Subject: [PATCH v8 3/3] crypto: hisilicon/hpre - fix missing DH/ECDH public key validation
Message-ID: <20261211202957.1456924-4-rc4d5a@protonmail.com>
In-Reply-To: <20261211202957.1456924-1-rc4d5a@protonmail.com>
References: <20261211202957.1456924-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: 84dfc2beca32a0f9e3f1b8e46e8a18f62af25f7a
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

hpre_dh_compute_value() and hpre_ecdh_compute_value() pass the peer's
DH/ECDH public value into the hardware queue without checking it
first. Neither hpre_hw_data_init() nor hpre_ecdh_src_data_init() do
any validation; they only format and DMA-map the buffer.

The generic software implementations this driver falls back to do
check it: crypto/dh.c's dh_is_pubkey_valid() rejects a DH public
value outside [2, p-2] unconditionally, as of commit 594cbee0cb40 ("crypto:
dh - fix missing DH public key validation on non-FIPS kernels"), and
crypto/ecc.c's ecc_is_pubkey_valid_partial() rejects an ECDH public
point that is zero, out of range, or not on the curve. HPRE's
hardware-accelerated path is the default/primary path, not the
fallback, so the DH/ECDH value check is normally skipped rather
than normally run.

Both algorithms are registered under their generic crypto_kpp names
("dh", "ecdh-nist-p192/256/384"), so any caller requesting those names
gets this unvalidated path whenever the hardware is present.
Two in-tree callers are affected:

- drivers/nvme/common/auth.c requests "ffdheNNNN(dh)" for NVMe-oF's
  in-band DH-HMAC-CHAP authentication, used by both
  drivers/nvme/host/auth.c and drivers/nvme/target/auth.c. Forcing the
  derived session key Ks to a known value lets an attacker who holds
  a handshake transcript perform an offline brute-force attack against
  the pre-shared key, which is what the DH exchange is documented to
  protect against on top of plain CHAP. With bidirectional
  authentication enabled, an attacker can obtain a transcript by
  connecting to the target directly and requesting it without valid
  credentials, exposing the target's authentication key
  (dhchap_ctrl_secret). Cryptographic soundness then relies solely on
  the strength of the target's key.

- net/bluetooth/smp.c allocates "ecdh-nist-p256" for LE Secure
  Connections pairing and performs no validation of the remote
  device's public key before calling compute_shared_secret(); it
  relies on the crypto_kpp backend. A peer can send an invalid
  public key and force the resulting DHKey to one of a small
  number of predictable values in a single pairing attempt.

Fixed by validating the peer-supplied value before it reaches the
hardware queue, in both compute_value() functions: for DH, rejecting
any value outside [2, p-2]; for ECDH, reusing ecc_is_pubkey_valid_partial()
after converting the raw big-endian coordinates HPRE already works
with into the digit form that function expects.

Fixes: c8b4b477079d ("crypto: hisilicon - add HiSilicon HPRE accelerator")
Fixes: 05e7b906aa7c ("crypto: hisilicon/hpre - add 'ECDH' algorithm")
Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>
---
v8:
 - Updated commit wording per Sashiko.

v7:
 - Reworded copy for accuracy per Sashiko.
 - hpre_dh_peer_pubkey_valid() no longer computes p - 1 or calls
   crypto_dh_decrement_be(): crypto_dh_pubkey_in_range() (patch 1/3)
   takes p directly again, without mutating y, so this function now
   passes ctx->dh.xa_p + key_sz straight through, to satisfy
   Sashiko's callout.
 - Removed the net/bluetooth/smp.c paragraph's explanation of a
   hpre_ecdh_msg_request_set() dst_len bug blocking that call path:
   that bug is already fixed upstream (commit 5184debe075b), so the
   call now reaches this patch's vulnerable code directly, with
   nothing blocking it.

v6:
 - Switched both rejection-path log lines (DH and ECDH) from dev_err()
   to dev_err_ratelimited().
 - Corrected the net/bluetooth/smp.c paragraph: the 2 * key_sz
   requirement belongs to generate_public_key() per
   hpre_ecdh_max_size()'s own comment; hpre_ecdh_msg_request_set()
   reuses it for compute_shared_secret() too, not the other way
   around.
(All found by Sashiko's automated review.)

No HiSilicon HPRE hardware was available to reproduce this. Verified
by applying this patch to an unmodified kernel tree and building
drivers/crypto/hisilicon/hpre/hpre_crypto.o directly (along with the
crypto_dh_pubkey_in_range() changes in crypto/dh_helper.c), confirming
both compile and link cleanly with no new warnings or errors. The DH
fix now reuses crypto_dh_pubkey_in_range() unmodified, passing
ctx->dh.xa_p + key_sz directly rather than computing p - 1; the
standalone test described in patch 1/3 covers that function's
correctness. The ECDH fix reuses ecc_is_pubkey_valid_partial() unmodified;
a separate standalone test confirmed its zero-padding of a
shorter-than-full-length coordinate produces the same byte layout as
hpre_ecdh_src_data_init()'s existing shift-based padding. A third
standalone test confirmed the coordinate-extraction offset correctly
accounts for curves whose coordinate size differs from the hardware
slot width (P-192's 24-byte coordinates inside the 32-byte P-256
slot), while P-256 and P-384 (where the two sizes already match) are
unaffected. A fourth standalone test confirmed the gap-byte check
rejects a crafted P-192 value with a non-zero byte outside its real
24-byte coordinate while still accepting both a plain 24-byte encoding
and a caller zero-padded out to the full 32-byte slot.

AI Disclosure: An AI assistant was used to assist with the
analysis and testing. I have verified the issue, the fix, and the
test results myself and take responsibility for this contribution,
per Documentation/process/coding-assistants.rst.

 drivers/crypto/hisilicon/hpre/hpre_crypto.c | 110 ++++++++++++++++++++++++=
++++
 1 file changed, 110 insertions(+)

diff --git a/drivers/crypto/hisilicon/hpre/hpre_crypto.c b/drivers/crypto/h=
isilicon/hpre/hpre_crypto.c
index 66a276786a7d..d9469c3a14f0 100644
--- a/drivers/crypto/hisilicon/hpre/hpre_crypto.c
+++ b/drivers/crypto/hisilicon/hpre/hpre_crypto.c
@@ -6,6 +6,7 @@
 #include <crypto/ecdh.h>
 #include <crypto/rng.h>
 #include <crypto/internal/akcipher.h>
+#include <crypto/internal/ecc.h>
 #include <crypto/internal/kpp.h>
 #include <crypto/internal/rsa.h>
 #include <crypto/kpp.h>
@@ -471,6 +472,37 @@ static int hpre_send(struct hpre_ctx *ctx, struct hpre=
_sqe *msg)
 =09return ret;
 }
=20
+static int hpre_dh_peer_pubkey_valid(struct hpre_ctx *ctx,
+=09=09=09=09     struct scatterlist *src,
+=09=09=09=09     unsigned int src_len, gfp_t gfp)
+{
+=09unsigned int key_sz =3D ctx->key_sz;
+=09u8 *y;
+=09size_t copied;
+=09int ret =3D 0;
+
+=09if (!src_len || src_len > key_sz)
+=09=09return -EINVAL;
+
+=09y =3D kzalloc(key_sz, gfp);
+=09if (!y)
+=09=09return -ENOMEM;
+
+=09copied =3D sg_copy_to_buffer(src, sg_nents_for_len(src, src_len),
+=09=09=09=09   y + (key_sz - src_len), src_len);
+=09if (copied !=3D src_len) {
+=09=09ret =3D -EINVAL;
+=09=09goto free_y;
+=09}
+
+=09if (!crypto_dh_pubkey_in_range(y, ctx->dh.xa_p + key_sz, key_sz))
+=09=09ret =3D -EINVAL;
+
+free_y:
+=09kfree(y);
+=09return ret;
+}
+
 static int hpre_dh_compute_value(struct kpp_request *req)
 {
 =09struct crypto_kpp *tfm =3D crypto_kpp_reqtfm(req);
@@ -478,6 +510,7 @@ static int hpre_dh_compute_value(struct kpp_request *re=
q)
 =09void *tmp =3D kpp_request_ctx(req);
 =09struct hpre_asym_request *hpre_req =3D PTR_ALIGN(tmp, hpre_align_sz());
 =09struct hpre_sqe *msg =3D &hpre_req->req;
+=09gfp_t gfp =3D req->base.flags & CRYPTO_TFM_REQ_MAY_SLEEP ? GFP_KERNEL :=
 GFP_ATOMIC;
 =09int ret;
=20
 =09ret =3D hpre_msg_request_set(ctx, req, false);
@@ -485,6 +518,12 @@ static int hpre_dh_compute_value(struct kpp_request *r=
eq)
 =09=09return ret;
=20
 =09if (req->src) {
+=09=09ret =3D hpre_dh_peer_pubkey_valid(ctx, req->src, req->src_len, gfp);
+=09=09if (unlikely(ret)) {
+=09=09=09dev_err_ratelimited(ctx->dev, "invalid peer public key, ret =3D %=
d!\n", ret);
+=09=09=09goto clear_all;
+=09=09}
+
 =09=09ret =3D hpre_hw_data_init(hpre_req, req->src, req->src_len, 1, 1);
 =09=09if (unlikely(ret))
 =09=09=09goto clear_all;
@@ -1526,6 +1565,71 @@ static int hpre_ecdh_dst_data_init(struct hpre_asym_=
request *hpre_req,
 =09return 0;
 }
=20
+static int hpre_ecdh_peer_pubkey_valid(struct hpre_ctx *ctx,
+=09=09=09=09       struct scatterlist *src,
+=09=09=09=09       unsigned int src_len)
+{
+=09const struct ecc_curve *curve =3D ecc_get_curve(ctx->curve_id);
+=09unsigned int nbytes =3D ctx->key_sz;
+=09unsigned int half =3D src_len >> 1;
+=09u8 coord_buf[2 * ECC_MAX_BYTES] =3D { };
+=09u64 x[ECC_MAX_DIGITS], y[ECC_MAX_DIGITS];
+=09struct ecc_point pk;
+=09unsigned int cbytes;
+=09size_t copied;
+
+=09if (!curve)
+=09=09return -EINVAL;
+
+=09/* ctx->key_sz is the hardware slot width, not the curve's own
+=09 * coordinate size: HPRE pads P-192 (24-byte coordinates) out to
+=09 * the wider 32-byte P-256 slot.
+=09 */
+=09cbytes =3D curve->g.ndigits << ECC_DIGITS_TO_BYTES_SHIFT;
+=09if (cbytes > nbytes)
+=09=09return -EINVAL;
+
+=09/*
+=09 * Src_data is gx and gy concatenated, each zero-padded up to
+=09 * nbytes, matching the convention hpre_ecdh_src_data_init() uses
+=09 * for the hardware submission path.
+=09 */
+=09if (!half || half > nbytes || 2 * nbytes > sizeof(coord_buf))
+=09=09return -EINVAL;
+
+=09copied =3D sg_pcopy_to_buffer(src, sg_nents_for_len(src, src_len),
+=09=09=09=09    coord_buf + (nbytes - half), half, 0);
+=09if (copied !=3D half)
+=09=09return -EINVAL;
+
+=09copied =3D sg_pcopy_to_buffer(src, sg_nents_for_len(src, src_len),
+=09=09=09=09    coord_buf + nbytes + (nbytes - half),
+=09=09=09=09    half, half);
+=09if (copied !=3D half)
+=09=09return -EINVAL;
+
+=09/*
+=09 * If half is wider than the curve's own coordinate size (only
+=09 * possible for P-192 inside the wider P-256 slot), the extra
+=09 * leading bytes of each half must be zero, or this isn't a
+=09 * value this curve can represent.
+=09 */
+=09if (half > cbytes &&
+=09    (memchr_inv(coord_buf + (nbytes - half), 0, half - cbytes) ||
+=09     memchr_inv(coord_buf + nbytes + (nbytes - half), 0, half - cbytes)=
))
+=09=09return -EINVAL;
+
+=09/*
+=09 * Extract each coordinate's cbytes-wide value from the end of
+=09 * its nbytes-wide zero-padded region.
+=09 */
+=09ecc_swap_digits(coord_buf + (nbytes - cbytes), x, curve->g.ndigits);
+=09ecc_swap_digits(coord_buf + nbytes + (nbytes - cbytes), y, curve->g.ndi=
gits);
+=09pk =3D ECC_POINT_INIT(x, y, curve->g.ndigits);
+
+=09return ecc_is_pubkey_valid_partial(curve, &pk);
+}
+
 static int hpre_ecdh_compute_value(struct kpp_request *req)
 {
 =09struct crypto_kpp *tfm =3D crypto_kpp_reqtfm(req);
@@ -1543,6 +1647,12 @@ static int hpre_ecdh_compute_value(struct kpp_reques=
t *req)
 =09}
=20
 =09if (req->src) {
+=09=09ret =3D hpre_ecdh_peer_pubkey_valid(ctx, req->src, req->src_len);
+=09=09if (unlikely(ret)) {
+=09=09=09dev_err_ratelimited(dev, "invalid peer public key, ret =3D %d!\n"=
, ret);
+=09=09=09goto clear_all;
+=09=09}
+
 =09=09ret =3D hpre_ecdh_src_data_init(hpre_req, req->src, req->src_len);
 =09=09if (unlikely(ret)) {
 =09=09=09dev_err(dev, "failed to init src data, ret =3D %d!\n", ret);
--=20
2.51.2

