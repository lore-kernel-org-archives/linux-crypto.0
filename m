Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984324;
	b=lBRtJ3pTPfo3tDlWajyK3bTvfZV39jtJNT5LKcuy+YiZbaKwNZzOSFVywon/wFdtyxe7
	 0AL53gjcFwXXORZn1jhGQscNTTIj3X3SqZOPQE3XkSM2nfbQ+i5mUpsclkOv1nNx+wPzH
	 1fKIOM2Q/dxaz1LWj1BpYj/Y5q3z2x/V7DO+HlbjduyemzKa0gCBApLAOa9wmFAC/ujn8
	 1HEJXqUemT6hBQbiRIvjKffJV+k1mLzaptzn+FRtlMlpxbSYlJv1RTAcTzh40tDrejRqd
	 skc5LBpXJ4u8DVJ4WNWa6QEwYwLmLmgQ9Q+G2mpGU2Fll3ExmyojuChJp+UJ1YjK0BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984324;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=RLZKtQVDayeaT/Xv+dFUHEiFgrFGOOZWOykOrk8i7Zg=;
	b=Vr+6jvUVpoLS9qKST8UNop4MzAPvQUIVitiq+yJruZYjdwuoC978HZSLEMAG9s9x9Ppp
	 6pahIwF/1ef/TGsXkjKxOg3OvFBFKajJl4aELSrXCmERrCzyuTLpUqjj616ti3D+LXJiS
	 D/0fForMhjYUPmLe9LkRbr11CarvuZKg0BHpVadNIOdizRezVqtWLLC4fnPEVESFfu8Na
	 m5F4VJ0Yv5Umc1rZ999BG6tYP4UHLArYiH1skSfItVHTmOjkKvx83uEIAXfrDXlAJKEVL
	 xrBxyr9nFf/mFFLkVkg7mZVfLFDcYVZFNQwb0myKr3/WC1UVMaKlsMCWKgb/p0rccWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=XwkBtN1W;
	arc=none smtp.remote-ip=79.135.106.30
Received: from mail-10630.protonmail.ch (mail-10630.protonmail.ch [79.135.106.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9935A606A325
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 10:18:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9935A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=XwkBtN1W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796984321; x=1797243521;
	bh=RLZKtQVDayeaT/Xv+dFUHEiFgrFGOOZWOykOrk8i7Zg=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=XwkBtN1W/I/r/0fafZ+kBLmR817/073iQXTTn3eyjx3gxB3YIlvERY3UpKbyJfd7R
	 Gnd7fhs91KihRSfCQlzwlA1d/MAUTinpFBM1Gu3OgwvFGCkKot/NaelIT5VzpOqEBj
	 G7XZrIOgmdwcULLMgFpIW+Yqre5y0MTJ/IV4s66bR2Ak+jB7HowgCK3ImdnQL9IT3D
	 I8wusezmnVf/BltaFZ6797HARJYbu+nS7oS04TmSgXcnQ4ETbI/Xw6sByMO2VP8Awb
	 xAGIpnmbUtMiNdAotXH2kUuA0IVJqRS3D8zHtVxAPNK8DOvidOwTT1OM/hDmNSDd1A
	 c0vLQ8t7ncezw==
Date: Fri, 11 Dec 2026 10:18:39 +0000
To: Herbert Xu <herbert@gondor.apana.org.au>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Giovanni Cabiddu <giovanni.cabiddu@intel.com>, Zhiqi Song <songzhiqi1@huawei.com>, Longfang Liu <liulongfang@huawei.com>, "David S . Miller" <davem@davemloft.net>, qat-linux@intel.com, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, Ryan Prinz <rc4d5a@protonmail.com>
Subject: [PATCH v5 1/3] crypto: dh - add shared DH public key range check
Message-ID: <20261211101811.1378827-2-rc4d5a@protonmail.com>
In-Reply-To: <20261211101811.1378827-1-rc4d5a@protonmail.com>
References: <20261211101811.1378827-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: 085be47940ce6096f5ff9ba3594d9d95fadb7861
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

Add a shared helper for the DH public key range check from SP800-56A
rev3 5.6.2.3.2 (2 <=3D y <=3D p - 2), operating on raw big-endian buffers.
Any "dh" backend can call this instead of carrying its own copy.

Zero-padding the peer's value and computing p - 1 stay the caller's
job, since that depends on how each backend already has the data;
only the comparison itself lives here.

Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>
---
v5: resent with a version number to match the rest of the set to
allow Sashiko to pick them up, per Giovanni's request. No content
change.

Verified by building crypto/dh_helper.o directly, confirming it
compiles cleanly with no new warnings or errors. Also verified with a
standalone build of the function under AddressSanitizer/UBSan,
exercising y =3D 0, 1, 2, p-2, p-1, p, a value larger than p, and an
ordinary interior value, each at both a multi-byte and a single-byte
p_size, plus p_size =3D 0 itself. All cases produced the expected
accept/reject result with no sanitizer reports.

AI Disclosure: An AI assistant was used to assist with the
analysis and testing. I have verified the fix and the test results
myself and take responsibility for this contribution, per
Documentation/process/coding-assistants.rst.

 crypto/dh_helper.c     | 32 ++++++++++++++++++++++++++++++++
 include/crypto/dh.h    | 22 ++++++++++++++++++++++
 2 files changed, 54 insertions(+)

diff --git a/crypto/dh_helper.c b/crypto/dh_helper.c
--- a/crypto/dh_helper.c
+++ b/crypto/dh_helper.c
@@ -91,6 +91,38 @@ int crypto_dh_encode_key(char *buf, unsigned int len, co=
nst struct dh *params)
 =09return 0;
 }

+/*
+ * Partial public key validation check from SP800-56A rev3 section
+ * 5.6.2.3.2: a DH public value is invalid unless 2 <=3D y <=3D p - 2.
+ * Does not depend on FIPS mode.
+ *
+ * @y and @p_minus_1 must both already be exactly @p_size bytes,
+ * big-endian; callers are responsible for zero-extending a shorter
+ * public value before calling this function.
+ */
+bool crypto_dh_pubkey_in_range(const u8 *y, const u8 *p_minus_1,
+=09=09=09       unsigned int p_size)
+{
+=09bool is_zero_or_one =3D true;
+=09unsigned int i;
+
+=09if (!p_size)
+=09=09return false;
+
+=09for (i =3D 0; i < p_size - 1; i++) {
+=09=09if (y[i]) {
+=09=09=09is_zero_or_one =3D false;
+=09=09=09break;
+=09=09}
+=09}
+
+=09if (is_zero_or_one && y[p_size - 1] <=3D 1)
+=09=09return false;
+
+=09return memcmp(y, p_minus_1, p_size) < 0;
+}
+EXPORT_SYMBOL_GPL(crypto_dh_pubkey_in_range);
+
 int crypto_dh_decode_key(const char *buf, unsigned int len, struct dh *par=
ams)
 {
 =09int err;
diff --git a/include/crypto/dh.h b/include/crypto/dh.h
--- a/include/crypto/dh.h
+++ b/include/crypto/dh.h
@@ -95,4 +95,26 @@ int crypto_dh_decode_key(const char *buf, unsigned int l=
en, struct dh *params)
 int __crypto_dh_decode_key(const char *buf, unsigned int len,
 =09=09=09   struct dh *params);

+/**
+ * crypto_dh_pubkey_in_range() - range-check a DH public value
+ * @y:=09=09Big-endian public value to check, zero-padded to @p_size
+ *=09=09bytes by the caller
+ * @p_minus_1:=09Big-endian (p - 1) for the same group as @y, @p_size byte=
s
+ * @p_size:=09Size of both @y and @p_minus_1 in bytes
+ *
+ * This is the partial public key validation check from SP800-56A rev3
+ * section 5.6.2.3.2: a DH public value is invalid unless 2 <=3D y <=3D p =
- 2.
+ * It does not depend on FIPS mode and is meant to be used by any backend
+ * that implements the "dh" kpp algorithm, hardware or software, so the
+ * check does not have to be reimplemented per backend.
+ *
+ * Both buffers must already be exactly @p_size bytes; callers are
+ * responsible for zero-extending a shorter public value before calling
+ * this function.
+ *
+ * Return: true if 2 <=3D y <=3D p - 2, false otherwise.
+ */
+bool crypto_dh_pubkey_in_range(const u8 *y, const u8 *p_minus_1,
+=09=09=09       unsigned int p_size);
+
 #endif
--=20
2.51.2

