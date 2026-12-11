Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992336;
	b=4JFRweXBs+S0hIezjtdKN0asw5aELReyqWMu2zkyv436q/9+sE+sxH8EBaO8jligss7X
	 OdOTGPJz2BEWU7cQbKsXqykYGX3hdYNJI/+NQ87rBmPbMcky8azAdR2I35xANOE14z5QG
	 +UGSb12c73OTwbkx4L4Nw2l0UT4w44mJPrFoc9Wn7Et6jRvjLJfz5nUxcAiD9/E0uy7+t
	 IEs/EhnLTd76myrBrMU6g+duZAOTksVm3SRb7Cu90O9jQDEKCiIj/TyiuAliy5YukB72c
	 Y1K6fJxLNmUGo3XKFRQuAsEyO77r8dQ78EoSgJ+qit4gKxxMJhHM86Vw13+Se+CouaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992336;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=9gCk3qRAjWZhvoJVLMG+3gcQYhCmaJr6n9BZiLR7Tm0=;
	b=YWEAY/I9RkJREbJ8GMZRqibkwvw3h3SVd1Th8WJx+RMPF43MzVY3qPSLPUVe1/HkowCZ
	 6BnjPXiUou1IOaz9xHHTxgO2MzZDZrV75BfwvUkIdjmkiIl64sc26Zpr2bvkviQweGlIJ
	 PCdp8lMZF9pgL22z71/l9eqXWNrIC0jBc4ut2yO4/xkfGZEcHVwgk+5o8/HN32B1vRcD0
	 pvar7JEpMf8pv5frbp0+e//LD4fJKRRpwfEeJf4+V1Jr1eCdPtqs0VRh4N1fwfkD9CcDb
	 dt7irEdFmb4u1iTxl9Qw4ABU7iCHokDICpUDGt6+p+0wFtsRufkEmFkItU5kVooIZIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b="r/kVszp8";
	arc=none smtp.remote-ip=185.70.43.16
Received: from mail-4316.protonmail.ch (mail-4316.protonmail.ch [185.70.43.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 334B7606A33F;
	Fri, 11 Dec 2026 12:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 334B7606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=r/kVszp8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796992327; x=1797251527;
	bh=9gCk3qRAjWZhvoJVLMG+3gcQYhCmaJr6n9BZiLR7Tm0=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=r/kVszp8sg/nSNvefb8bXppcChiWNqvwrKcxcxPy1OF5uWs/h/aXuJKBxnPD7WPtL
	 eP7ZVmteIsiahHKbLYlbTba9wAtyOlLSjFfDJdwdC9v056VIqBXRJhDge054jUnS2V
	 0s+8tgADGhE4F6WE2V88PvYKzvw1gKTK2kg/iF9GqvZqVFTZH0j1U15n87OrI+GGsl
	 epeL7CTjp7473G9NdQDMIWSmHWYfzji6X/ENK5R5g3dGjFoLHHUdlJ4200Li+UGMwo
	 GoA+ac2gIVLmYd0N8eeX5ORCPapKr5Jmtvb2cDjn7OR2nynfPlkHNHTelLdLW4eCws
	 RVXra+wRc9C7w==
Date: Fri, 11 Dec 2026 12:32:00 +0000
To: Herbert Xu <herbert@gondor.apana.org.au>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Giovanni Cabiddu <giovanni.cabiddu@intel.com>, Zhiqi Song <songzhiqi1@huawei.com>, Longfang Liu <liulongfang@huawei.com>, "David S . Miller" <davem@davemloft.net>, qat-linux@intel.com, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, Ryan Prinz <rc4d5a@protonmail.com>
Subject: [PATCH v6 1/3] crypto: dh - add shared DH public key range check
Message-ID: <20261211123131.1396122-2-rc4d5a@protonmail.com>
In-Reply-To: <20261211123131.1396122-1-rc4d5a@protonmail.com>
References: <20261211123131.1396122-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: dbdbf3420082c2f2eb0ba5b538a86d5192f56bbc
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

Zero-padding the peer's value stays the caller's job, since that
depends on how each backend already has the data; only the
comparison itself lives here.

Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>
---
v6:
 - Added #include <linux/types.h>; bool and u8 were used without it.
 - Changed to take p directly instead of requiring the caller to
   precompute p - 1, using the caller's y buffer as scratch space
   instead of needing an extra allocation.
(Both found by Sashiko's automated review.)

Verified by building crypto/dh_helper.o directly, confirming it
compiles cleanly with no new warnings or errors. Also verified under
AddressSanitizer/UBSan, exercising y =3D 0, 1, 2, p-2, p-1, p, a value
at the maximum representable size (the overflow case the scratch-space
approach has to handle correctly), and an ordinary interior value,
each at both a multi-byte and a single-byte p_size, plus p_size =3D 0
itself. All cases produced the expected accept/reject result with no
sanitizer reports.

AI Disclosure: An AI assistant was used to assist with the
analysis and testing. I have verified the fix and the test results
myself and take responsibility for this contribution, per
Documentation/process/coding-assistants.rst.

 crypto/dh_helper.c  | 44 ++++++++++++++++++++++++++++++++++++++++++++
 include/crypto/dh.h | 14 ++++++++++++++
 2 files changed, 58 insertions(+)

diff --git a/crypto/dh_helper.c b/crypto/dh_helper.c
index 2d499879328b..3f53af7ca4d5 100644
--- a/crypto/dh_helper.c
+++ b/crypto/dh_helper.c
@@ -91,6 +91,50 @@ int __crypto_dh_decode_key(const char *buf, unsigned int=
 len, struct dh *params)
 =09return 0;
 }
=20
+/*
+ * Partial public key validation check from SP800-56A rev3 section
+ * 5.6.2.3.2: a DH public value is invalid unless 2 <=3D y <=3D p - 2.
+ * Does not depend on FIPS mode.
+ *
+ * @y must already be exactly @p_size bytes, big-endian; callers are
+ * responsible for zero-extending a shorter public value before
+ * calling this function. @y is used as scratch space and is left
+ * modified on return; callers must not rely on its value afterward.
+ */
+bool crypto_dh_pubkey_in_range(u8 *y, const u8 *p, unsigned int p_size)
+{
+=09bool is_zero_or_one =3D true;
+=09bool overflowed =3D true;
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
+=09/* y <=3D p - 2 iff y + 1 < p. */
+=09for (i =3D p_size; i-- > 0;) {
+=09=09if (++y[i]) {
+=09=09=09overflowed =3D false;
+=09=09=09break;
+=09=09}
+=09}
+
+=09if (overflowed)
+=09=09return false;
+
+=09return memcmp(y, p, p_size) < 0;
+}
+EXPORT_SYMBOL_GPL(crypto_dh_pubkey_in_range);
+
 int crypto_dh_decode_key(const char *buf, unsigned int len, struct dh *par=
ams)
 {
 =09int err;
diff --git a/include/crypto/dh.h b/include/crypto/dh.h
index 7b863e911cb4..ab71007fa1d3 100644
--- a/include/crypto/dh.h
+++ b/include/crypto/dh.h
@@ -8,6 +8,8 @@
 #ifndef _CRYPTO_DH_
 #define _CRYPTO_DH_
=20
+#include <linux/types.h>
+
 /**
  * DOC: DH Helper Functions
  *
@@ -95,4 +97,16 @@ int crypto_dh_decode_key(const char *buf, unsigned int l=
en, struct dh *params);
 int __crypto_dh_decode_key(const char *buf, unsigned int len,
 =09=09=09   struct dh *params);
=20
+/**
+ * crypto_dh_pubkey_in_range() - range-check a DH public value
+ * @y:=09=09Value to check, modified in place as scratch space
+ * @p:=09=09Modulus for the same group as @y
+ * @p_size:=09Size of both @y and @p in bytes
+ *
+ * SP800-56A rev3 5.6.2.3.2 partial validation.
+ *
+ * Return:=09true if 2 <=3D y <=3D p - 2, false otherwise
+ */
+bool crypto_dh_pubkey_in_range(u8 *y, const u8 *p, unsigned int p_size);
+
 #endif
--=20
2.51.2

