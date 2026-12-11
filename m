Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017753;
	b=aARMj/UpNvQgMzcCw02//OOQrtKRviMmc+8GuN5BAIde+4eeXrRi/tmCi8A+bOUzDmn5
	 /zL8z/PxQxJ1SfwgpUIdtIzgGKORArV5qPXcjaIgT/1eyX1u27In+u/HidVe5QijwHSdE
	 8ydALUUszbT637qn4PCSqlKykoR03+idsNpwfPOsJsVl0g5mTjyp50KWBhtx5zBa1o/ze
	 d9Kl5eHJRYtyMYLubm4+EJCLqzhXQKnwcRIp+a1LrfSkF6QPx8Hy0Sq4LM2p1m+YolIeP
	 H8mFa7OuHpjIZnTQjY7yG5seVSvh0tqgVrT2gBm1soUdUiw2oTFEFsaO/TCSC+u8fGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017753;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=snj9M6LC8oEN5ici79K7tGS1q3+MRrpxOEkPDHr1kx0=;
	b=Eom1d8gNJRRDGGODXfJ5uKyWYDuzl/5j+l1bmhmKIByhWGTVSm6O3sRYTVKrNawC+Nci
	 JwslagDTQ2vuMH98ZqbhEzB8aMef8a3+30+SSaxiST0wMva02fUmenJeh6wuhD+HoNDxH
	 2TBNnmm+iejPKBFLdeMh08LCFquKmaqsStW8NK3Zeu0VzmP+n1zlOlZWK1y0ibW60a7LG
	 EMEuRzPOGxQjBXYzd/X/QZKGWLReqm9MSZxvzZeyeF5IAQam+HQ0g9iTuKIKXEzUDNwgE
	 7ksA9rQ6YsWTrWfknpgcVge3g5sicPFm3GTOZ9g2DOwtuBycHEssK2J0Dfd6Q9h6H1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b="F/KkO7xm";
	arc=none smtp.remote-ip=109.224.244.116
Received: from mail-244116.protonmail.ch (mail-244116.protonmail.ch [109.224.244.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E844F606A327
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 19:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E844F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=F/KkO7xm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797017750; x=1797276950;
	bh=snj9M6LC8oEN5ici79K7tGS1q3+MRrpxOEkPDHr1kx0=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=F/KkO7xmH+SoLCK+M8GnCAHHODJEDhmL2DfFbyYSk4QCoayUyueoTlr68q8O0qQpb
	 pQbQYFmM8cqw39EAV51s8IbhDO/lDbz+P+jQUtlDzgTFBokN8Pz8t4OcDdxySS42xW
	 DHxD7eomL6KWOeiCYfe+EuW1/XPM15nEmkC48rxvJjp6YUu5k0Vhx2egBhkbNJ7nwl
	 wc6sA0HVzf7x71l4kl7VgrpgsdpaRfaaMsaS/J4peQ96Rwc7H0Xvw+zfYd4b7vQbP6
	 SJo+0N/bVmWYad+sPC/+kAFM8Yq40YO3bff74ML7gQ+tqDbo1wLKqaDQn27Xf5cxjr
	 R0bzT2aUkglUg==
Date: Fri, 11 Dec 2026 19:35:47 +0000
To: Herbert Xu <herbert@gondor.apana.org.au>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Giovanni Cabiddu <giovanni.cabiddu@intel.com>, Zhiqi Song <songzhiqi1@huawei.com>, Longfang Liu <liulongfang@huawei.com>, "David S . Miller" <davem@davemloft.net>, qat-linux@intel.com, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, Ryan Prinz <rc4d5a@protonmail.com>
Subject: [PATCH v7 1/3] crypto: dh - add shared DH public key range check
Message-ID: <20261211193512.1450839-2-rc4d5a@protonmail.com>
In-Reply-To: <20261211193512.1450839-1-rc4d5a@protonmail.com>
References: <20261211193512.1450839-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: 23791ebd035b72235816152da81d7030f1891050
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
v7:
 - crypto_dh_pubkey_in_range() no longer mutates its y argument: both
   y and p are now const. The upper bound is checked by computing
   p - y one byte at a time and tracking only whether the result is
   0, 1, or neither, instead of incrementing y and comparing it to p.
   This is done for efficiency to avoid needing a buffer or mutating
   either input.
(found by Sashiko's automated review.)

v6:
 - Added #include <linux/types.h>; bool and u8 were used without it.
 - Changed to take p directly instead of requiring the caller to
   precompute p - 1, using the caller's y buffer as scratch space
   instead of needing an extra allocation.
(Both found by Sashiko's automated review.)

Verified by building crypto/dh_helper.o directly, confirming it
compiles cleanly with no new warnings or errors. Also verified under
AddressSanitizer/UBSan: exhaustively over all 65536 (p, y) byte pairs
at p_size =3D 1; exhaustively over the 256-byte-boundary-crossing region
at p_size =3D 2; and over 200,000 random trials at p_size =3D 64 (512
bits, a realistic DH modulus size), cross-checked against an
independently-written reference implementation using a different
method (literal p - 1 computed by decrement, compared with memcmp()).
Each case was also rerun at both -O0 and -O2 to rule out
compiler-optimization sensitivity in the byte-wise arithmetic. All
cases matched the reference implementation's accept/reject result
with no sanitizer reports.

AI Disclosure: An AI assistant was used to assist with the
analysis and testing. I have verified the fix and the test results
myself and take responsibility for this contribution, per
Documentation/process/coding-assistants.rst.

 crypto/dh_helper.c  | 62 +++++++++++++++++++++++++++++++++++++++++++++++++=
++++
 include/crypto/dh.h | 15 +++++++++++++
 2 files changed, 77 insertions(+)

diff --git a/crypto/dh_helper.c b/crypto/dh_helper.c
index 2d499879328b..e016dcefc304 100644
--- a/crypto/dh_helper.c
+++ b/crypto/dh_helper.c
@@ -91,6 +91,68 @@ int __crypto_dh_decode_key(const char *buf, unsigned int=
 len, struct dh *params)
 =09return 0;
 }
=20
+/*
+ * Partial public key validation check from SP800-56A rev3 section
+ * 5.6.2.3.2: a DH public value is invalid unless 2 <=3D y <=3D p - 2.
+ * Does not depend on FIPS mode.
+ *
+ * @y and @p must both already be exactly @p_size bytes, big-endian;
+ * callers are responsible for zero-extending a shorter public value
+ * before calling this function.
+ *
+ * The upper bound is checked without ever materializing p - 1 or
+ * y + 1: compute p - y one byte at a time, least significant byte
+ * first, the way long subtraction works, but only track whether the
+ * (never stored) result is exactly 0, exactly 1, or neither, which
+ * is enough to know whether y <=3D p - 2, without needing a scratch
+ * buffer, mutating either input, or any extra allocation.
+ */
+bool crypto_dh_pubkey_in_range(const u8 *y, const u8 *p, unsigned int p_si=
ze)
+{
+=09bool is_zero_or_one =3D true;
+=09bool diff_is_zero =3D true, diff_is_one =3D true;
+=09unsigned int borrow =3D 0;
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
+=09for (i =3D p_size; i-- > 0;) {
+=09=09int diff =3D (int)p[i] - (int)y[i] - (int)borrow;
+
+=09=09if (diff < 0) {
+=09=09=09diff +=3D 256;
+=09=09=09borrow =3D 1;
+=09=09} else {
+=09=09=09borrow =3D 0;
+=09=09}
+
+=09=09if (diff !=3D 0)
+=09=09=09diff_is_zero =3D false;
+
+=09=09if (i =3D=3D p_size - 1) {
+=09=09=09if (diff !=3D 1)
+=09=09=09=09diff_is_one =3D false;
+=09=09} else if (diff !=3D 0) {
+=09=09=09diff_is_one =3D false;
+=09=09}
+=09}
+
+=09/* borrow set here means y > p. */
+=09return !borrow && !diff_is_zero && !diff_is_one;
+}
+EXPORT_SYMBOL_GPL(crypto_dh_pubkey_in_range);
+
 int crypto_dh_decode_key(const char *buf, unsigned int len, struct dh *par=
ams)
 {
 =09int err;
diff --git a/include/crypto/dh.h b/include/crypto/dh.h
index 7b863e911cb4..d7b9d5439ec1 100644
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
@@ -95,4 +97,17 @@ int crypto_dh_decode_key(const char *buf, unsigned int l=
en, struct dh *params);
 int __crypto_dh_decode_key(const char *buf, unsigned int len,
 =09=09=09   struct dh *params);
=20
+/**
+ * crypto_dh_pubkey_in_range() - range-check a DH public value
+ * @y:=09=09Big-endian public value to check, zero-padded to @p_size
+ *=09=09bytes by the caller
+ * @p:=09=09Big-endian modulus for the same group as @y, @p_size bytes
+ * @p_size:=09Size of both @y and @p in bytes
+ *
+ * SP800-56A rev3 5.6.2.3.2 partial validation.
+ *
+ * Return:=09true if 2 <=3D y <=3D p - 2, false otherwise
+ */
+bool crypto_dh_pubkey_in_range(const u8 *y, const u8 *p, unsigned int p_si=
ze);
+
 #endif
--=20
2.51.2

