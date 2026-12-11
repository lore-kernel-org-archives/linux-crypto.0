Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021050;
	b=gDxhMVqZZMTaVBfqSry/dhcY7WAax4D1urZsWtVIwbpZRBB3su9bcMQJu5K4Np4B6sdm
	 9IElLhVYGtQi6DSyhOjU4uzjkp6Qe1WcWCeZSC5KZpUd3E/8ydnhqBsDv+FnlDMt7M8y1
	 lYT99LqqItWkKp5lwXYPrUiiY/LavBzY0dySGyzJ2bC3p8mSLgeWRg3Dfnmrc4zWc/fZj
	 lP7Ro4uCI0ATk+UPp4XhDOGxkpLmPWV8encmxio99wN7P9hsHXOtVo8dotoeeONdKyqZ1
	 P0xkPTungbBZNE9Jno2iDhs61WgTpH4vBTFOAUhEtgGqI54O1DcbNSRM23aO0Rp8W5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021050;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=IQuJ9Y8SbjyadS2bXBQq1nH5LcVeIrAESeq/zOU/vjU=;
	b=r4Vw/xGbaVWynTCm6Rv/4bfEWGpQsHJN1Qron2mpHY0FubaSDthRGRjD19KvZ7OdrGGK
	 cY5+sx09xuQKVW9ta0HiMA7QAumhe+mpELcZKbM7/huFduGqdzKESEDUt/bydzZ+BIcmS
	 HSTzftCk1uUE0BEgMIKtr3oWc4hD8QJKnEip1m9VTohV62bqSpbi7gRVuepoDWvsDSZHG
	 MH0LX4UQeDE1KC/GmTCM5N7zY/6u4HocXoX+U4k+vtfsxTbe2klJiczSoBU3OVyDFuiGE
	 JgVywtLtLuOJ290BlnoGWLXSiSns5zQFDMrzWhf0B0F8/nK8zDvxZokCxr0wGef7Ifg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=PBNMdrkD;
	arc=none smtp.remote-ip=109.224.244.16
Received: from mail-24416.protonmail.ch (mail-24416.protonmail.ch [109.224.244.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C304606A31A;
	Fri, 11 Dec 2026 20:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C304606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=PBNMdrkD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797021048; x=1797280248;
	bh=IQuJ9Y8SbjyadS2bXBQq1nH5LcVeIrAESeq/zOU/vjU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=PBNMdrkDJC7wKAgtOejRrq2WvrcOHRu4UUVwV2KF6IB/1gJjzOD3w/T4rBkOLuG/a
	 yb1j/8LlxVpUDKq1MJxRf/zDLzK0+fn2yPD6rbNBI60m8i1MNeeoNzjgWcXMYYwa6s
	 nNFkxQxaPkXNIcUXEZJRYyeQpRR9z1NnevhsfU1qzJALiAgO20F79uShy6xG70Qun1
	 0BM8+0HX+ju91I6u6d+7WjMwEPAZAGJ0CxDbLrcX6LlsuOfc6fqwYHMX26aegBePbO
	 scR+d+7UOD7IE5PM1gpRutGtKivYtbBg2BNqJE9t6zWc/a47ho8cZX1N2Q/+3wuOyH
	 DIuzWuRj10y6Q==
Date: Fri, 11 Dec 2026 20:30:44 +0000
To: Herbert Xu <herbert@gondor.apana.org.au>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Giovanni Cabiddu <giovanni.cabiddu@intel.com>, "David S . Miller" <davem@davemloft.net>, qat-linux@intel.com, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, Ryan Prinz <rc4d5a@protonmail.com>
Subject: [PATCH v8 2/3] crypto: qat - fix missing DH public key validation
Message-ID: <20261211202957.1456924-3-rc4d5a@protonmail.com>
In-Reply-To: <20261211202957.1456924-1-rc4d5a@protonmail.com>
References: <20261211202957.1456924-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: 3042f1fa93f2e11e73b754c306e181457be7a86f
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
v8:
 - Resending with no changes, to match version numbers with patch
   3/3's commit wording change, in order for Sashiko to review.

v7:
 - Removed qat_dh_peer_pubkey_valid() and its separate y
   allocation/copy. qat_dh_compute_value() now calls
   crypto_dh_pubkey_in_range() directly on vaddr, right after
   dma_map_single() succeeds.
 - Kept the empty-src check (!req->src_len) that
   qat_dh_peer_pubkey_valid() used to make, now inline where the rest
   of the req->src handling lives.
(flagged by Sashiko's automated review.)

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

No Intel QuickAssist hardware was available to reproduce this.
Verified by building the modified driver (along with crypto/dh.c,
crypto/dh_helper.c and crypto/kpp.c) against an unmodified kernel
tree on x86_64, confirming the module compiles and links cleanly with
no new warnings. As of v7, the validation call itself is unchanged;
the only change is where it's made: directly on vaddr, after
dma_map_single() has already succeeded, which is the only path that
reaches the new check, so the existing unmap_src cleanup label is
always entered with a mapping that was actually established. This
removes the separate y buffer the earlier version needed only to
duplicate that same mapped data.

AI Disclosure: An AI assistant was used to assist with the
analysis and testing. I have verified the vulnerability, the fix, and
the test results myself and take responsibility for this contribution,
per Documentation/process/coding-assistants.rst.

 drivers/crypto/intel/qat/qat_common/qat_asym_algs.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/crypto/intel/qat/qat_common/qat_asym_algs.c b/drivers/=
crypto/intel/qat/qat_common/qat_asym_algs.c
index 77d59e977472..377319487711 100644
--- a/drivers/crypto/intel/qat/qat_common/qat_asym_algs.c
+++ b/drivers/crypto/intel/qat/qat_common/qat_asym_algs.c
@@ -280,6 +280,9 @@ static int qat_dh_compute_value(struct kpp_request *req=
)
=20
 =09ret =3D -ENOMEM;
 =09if (req->src) {
+=09=09if (!req->src_len)
+=09=09=09return -EINVAL;
+
 =09=09/*
 =09=09 * src can be of any size in valid range, but HW expects it to
 =09=09 * be the same as modulo p so in case it is different we need
@@ -307,6 +310,11 @@ static int qat_dh_compute_value(struct kpp_request *re=
q)
 =09=09=09=09=09=09     DMA_TO_DEVICE);
 =09=09if (unlikely(dma_mapping_error(dev, qat_req->in.dh.in.b)))
 =09=09=09goto unmap_src;
+
+=09=09if (!crypto_dh_pubkey_in_range(vaddr, ctx->p, ctx->p_size)) {
+=09=09=09ret =3D -EINVAL;
+=09=09=09goto unmap_src;
+=09=09}
 =09}
 =09/*
 =09 * dst can be of any size in valid range, but HW expects it to be the
--=20
2.51.2

