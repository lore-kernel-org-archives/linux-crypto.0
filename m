Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992347;
	b=Iu01MIaPi9Fou/QTxTFsPnzfBbdXdbh3YiOmXOnQJ+7IFt4Svyft19qOdLd9p5TU+Usr
	 GEiy3Qm/tPA8Tcb65G67IXAovpjZReEM1okTs3f/dX74b5+6dUJKXCPJTMtKMg9GpUCot
	 M8gYKlIDXyTPj+8GOQW22ss+3r2tx0h1hq20oiWGmfESqEw4eNDIn959Jfz0za2DaNqXO
	 5qx8NNJoDdahqd3gVWQDfUVLizNH+UQ+OLJ9zIGLDhslT9fyaiL5Rb16idMCgP6g2CsHQ
	 ByvUU45izkfq2ko+dLqFz1cM3seHtNUkuHPDofT0X0JLL4CAZknG5apVo8GuGplTqTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992347;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=fzEE9rqv/ejZX1EV8NuPm6rskMQZz5IObIStZUTbVI4=;
	b=lBjmOfGCdVrjCeApoGi6ls3/6uf2xuv4G1ENb79hgGXG9FtiUzsAiH8QWoNfY0aw8GVG
	 eqpVUWzmZLDmx+UZFNKplYUii2CJ7BwGgpSza7BlQL80f0VRffxy0l8Vv3KEfUNU8QiO/
	 cIvWIMRZ5wibJrjF9MKxRfEHm5HAvnPqExnt+N1h5sqVgFrPZ3TJuUfQhPcdYmoDagBPJ
	 HlwPBCcZ5kFXQXDcJ1YjGFPOi0oSROfZ65iqbPCAcd12TLxPC54tZj/lMzGUNJ1FOxF5N
	 NuHQnaOEKdgUoHme+kqWN8EeEgsPGLwKVNbCIQ7Z/tdTu9sCb3yVLEqafzWmxZivGBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=nQD1apI7;
	arc=none smtp.remote-ip=185.70.43.16
Received: from mail-4316.protonmail.ch (mail-4316.protonmail.ch [185.70.43.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F52606A31A;
	Fri, 11 Dec 2026 12:32:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0F52606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=nQD1apI7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796992335; x=1797251535;
	bh=fzEE9rqv/ejZX1EV8NuPm6rskMQZz5IObIStZUTbVI4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=nQD1apI73kXz59w1sL7WdjFpBEZho9U57gGtazCOLaa6cOGMH+8stq+hm55J3+Uhh
	 /uy7rPjZbqMLG85brvOYmjKFXN0PFgwao3LfAtjlri5zEwsFVzq0uQybQMWTE9e9Tv
	 OmyEOD+pIj6Nh3UQmVreRM7390pz37LRQ7GgCVd8zjFPoGN1pGzspiHoN6EcK/90/u
	 e1CxMthQNs3+I8KP2pIclxawPe40YfUyHExbQK7a00z6t2KCJ0/G0pclU6iULpnUWu
	 DarJL5mk9j7xDEMr600TdBtEnZhXZuZY3EWTLpnw+CBnLQoMCkrGuxd9jQExHHQaB7
	 22PVvSwB43y0A==
Date: Fri, 11 Dec 2026 12:32:10 +0000
To: Herbert Xu <herbert@gondor.apana.org.au>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Giovanni Cabiddu <giovanni.cabiddu@intel.com>, "David S . Miller" <davem@davemloft.net>, qat-linux@intel.com, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, Ryan Prinz <rc4d5a@protonmail.com>
Subject: [PATCH v6 2/3] crypto: qat - fix missing DH public key validation
Message-ID: <20261211123131.1396122-3-rc4d5a@protonmail.com>
In-Reply-To: <20261211123131.1396122-1-rc4d5a@protonmail.com>
References: <20261211123131.1396122-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: aeccc5bf6010da6b7b6bdc388a7b7ecb05bedf29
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

qat_dh_compute_value() passes the peer's DH public value into the
hardware queue without checking it. The only checks on req->src are
on length (req->src_len > ctx->p_size); never on the value itself.

crypto/dh.c's dh_is_pubkey_valid() is the generic software check for
this: it rejects a value outside [2, p-2] unconditionally, plus a
FIPS-only subgroup-order check on top. QAT's hardware path has no
equivalent check in either mode.

QAT registers "dh" at cra_priority 1000, versus the generic software
implementation's 100, so any caller requesting "dh" gets this
unvalidated path whenever a QAT device is present and the requested
modulus size (1536/2048/3072/4096 bits) is one QAT supports;
qat_dh_set_secret() only falls back to software for sizes outside
that set.

drivers/nvme/common/auth.c requests "ffdheNNNN(dh)" for NVMe-oF's
in-band DH-HMAC-CHAP authentication. Three of its five supported
group sizes, 2048, 3072 and 4096 bits, match QAT's hardware sizes.
Forcing the derived session key Ks to a known value lets an
attacker who holds a handshake transcript perform an offline
brute-force attack against the pre-shared key, which is what the DH
exchange is documented to protect against on top of plain CHAP.

Fixed by validating the peer-supplied value before it reaches the
hardware queue, rejecting any value outside [2, p-2].

Fixes: c9839143ebbf ("crypto: qat - Add DH support")
Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>
---
v6:
 - Corrected the description of dh_is_pubkey_valid(): it does more
   than a [2, p-2] range check (also a FIPS-only subgroup-order
   check), and the range check itself now runs unconditionally, not
   only in FIPS mode (see commit 594cbee0cb40, "crypto: dh - fix
   missing DH public key validation on non-FIPS kernels").
 - crypto_dh_pubkey_in_range() (patch 1/3) now takes p directly
   instead of a precomputed p - 1, so this driver no longer computes
   or allocates p - 1 at all; it just passes ctx->p straight through.
(Both found by Sashiko's automated review.)

v3:
 - Giovanni pointed out that this range check was about to exist
   twice, byte-for-byte identical, once here and once in the
   HiSilicon HPRE fix for the same bug. Moved the comparison itself
   into crypto_dh_pubkey_in_range() in crypto/dh_helper.c, exported
   via dh.h, so this and the HPRE fix (and the generic software path,
   if that's wired up too) share one implementation instead of each
   carrying a private copy. This driver's own zero-padding is
   unchanged; only the final comparison call moved. Depends on patch
   1/3 of this series ("crypto: dh - add shared DH public key range
   check").
v2:
 - Corrected the Fixes: tag, found by Sashiko's automated review:
   2acbb8771f6a only added the req->src_len > ctx->p_size length
   check, to fix an unrelated integer underflow; it's unrelated to
   the missing value check this patch adds. That's been missing
   since DH support was first added, in c9839143ebbf, which is now
   the correct tag.

No Intel QuickAssist hardware was available to reproduce this.
Verified by building the modified driver (along with crypto/dh.c,
crypto/dh_helper.c and crypto/kpp.c) against an unmodified kernel
tree on x86_64, confirming the module compiles and links cleanly with
no new warnings; and verifying the range-check arithmetic in a
standalone test exercising the boundary values 0, 1, 2, p-2, p-1, p
and a value larger than p, which all produced the expected
accept/reject result. The comparison is now crypto_dh_pubkey_in_range()
unmodified rather than a private copy, and as of v6 this driver no
longer computes p - 1 at all; its own buffer handling is limited to
zero-padding y.

AI Disclosure: An AI assistant was used to assist with the
analysis and testing. I have verified the vulnerability, the fix, and
the test results myself and take responsibility for this contribution,
per Documentation/process/coding-assistants.rst.

 drivers/crypto/intel/qat/qat_common/qat_asym_algs.c | 30 +++++++++++++++++=
+++++
 1 file changed, 30 insertions(+)

diff --git a/drivers/crypto/intel/qat/qat_common/qat_asym_algs.c b/drivers/=
crypto/intel/qat/qat_common/qat_asym_algs.c
index 77d59e977472..8d46d4d5b490 100644
--- a/drivers/crypto/intel/qat/qat_common/qat_asym_algs.c
+++ b/drivers/crypto/intel/qat/qat_common/qat_asym_algs.c
@@ -216,6 +216,30 @@ static unsigned long qat_dh_fn_id(unsigned int len, bo=
ol g2)
 =09}
 }
=20
+static int qat_dh_peer_pubkey_valid(struct qat_dh_ctx *ctx,
+=09=09=09=09    struct scatterlist *src,
+=09=09=09=09    unsigned int src_len, gfp_t flags)
+{
+=09unsigned int p_size =3D ctx->p_size;
+=09u8 *y;
+=09int ret =3D 0;
+
+=09if (!src_len || src_len > p_size)
+=09=09return -EINVAL;
+
+=09y =3D kzalloc(p_size, flags);
+=09if (!y)
+=09=09return -ENOMEM;
+
+=09scatterwalk_map_and_copy(y + (p_size - src_len), src, 0, src_len, 0);
+
+=09if (!crypto_dh_pubkey_in_range(y, ctx->p, p_size))
+=09=09ret =3D -EINVAL;
+
+=09kfree_sensitive(y);
+=09return ret;
+}
+
 static int qat_dh_compute_value(struct kpp_request *req)
 {
 =09struct crypto_kpp *tfm =3D crypto_kpp_reqtfm(req);
@@ -241,6 +265,12 @@ static int qat_dh_compute_value(struct kpp_request *re=
q)
 =09if (req->src_len > ctx->p_size)
 =09=09return -EINVAL;
=20
+=09if (req->src) {
+=09=09ret =3D qat_dh_peer_pubkey_valid(ctx, req->src, req->src_len, flags)=
;
+=09=09if (unlikely(ret))
+=09=09=09return ret;
+=09}
+
 =09memset(msg, '\0', sizeof(*msg));
 =09ICP_QAT_FW_PKE_HDR_VALID_FLAG_SET(msg->pke_hdr,
 =09=09=09=09=09  ICP_QAT_FW_COMN_REQ_FLAG_SET);
--=20
2.51.2

