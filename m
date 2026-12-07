Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796666799;
	b=VXjqQZZkMr3/PrpzecHOn0/Qb6HELsYdTjEaOrMiz7h9gSjH3TIUz5Rervh/ei18G5mZ
	 fiktmCZSIBepV+osPCFkgbyDxZYPH3JP3l4GAck1YlO4IwZqknWO5i6AvcQC9cNdb5McX
	 8zvJnHRuFc60iT7si2Zwvyt8rZf0MWFRjMK6mJYqLzDw3xPPjhhghLu/S0MOa1lrX78bW
	 FV4gnm5TvgAH517GFj9Ld0ZdgbXxIFveSqxIq3i7h4U2PM+LuLY2mG1YZSEh2+yn/2yQR
	 LGEqN/n3HrNM/gV4y4jHsZktgZGvYTG62KVv9IqhnKySFgBGrcG0g7RiaCItcICXG+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666799;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=d4aFyNK2eEo+hfjerJ4l3rF0gDN4EAqqe+evtK8d2h8=;
	b=kZ76/IaL6j3fohNWsfwYo1LHyECMlF83nY2v/9qtrRkLXUh+vewO7xaeqJDv5aRTGF41
	 reQ/ms8gXj3gvizC1Dh2ABHSPGbMmYfzHTsILQsm6bspFjf1iwqFMzyvyTlCAI9qQ8w5f
	 r8QVfcv26ebw5biFkJRXY7toqu4o/FCPdCwb/qgQGtyZKV74+VbgMZAOQbl0b2MDGQEfp
	 zT4xCTqkRIuc0pUcp+ILvSotI12QCYRjqOeQfYNTbLrbVQieaTVf2ws+sozc0IRpkrxTF
	 18qtdt/DGtQ1tuVL14BS+ZPoq6HcAK1yYqxJDu2F/R6mZM78B0Z1sDbH1+ltzGkWOCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=X1EsEyNZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A82E5606A32D;
	Mon,  7 Dec 2026 18:06:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A82E5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=X1EsEyNZ
ARC-Seal: i=1; a=rsa-sha256; t=1796666785; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=RzQmOSEQaRFnpIu2l1fgTdViKw2UQakM2qkg6SJXAF9xZ9ivZIFXlExIhQtq9b/wz+xN8lzYVQaKRVvDMt/DrZ48+U1TGVSpQorV0jt23gCKBCm68Yw/FLmHS+jq/TTGQkJr0J+c9tgS65Rmk4kT36us91E7ltHLw4zg5xX63ZY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796666785; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=d4aFyNK2eEo+hfjerJ4l3rF0gDN4EAqqe+evtK8d2h8=; 
	b=BDqTF8R4KKYxLu+ze1e4MAqsWwiny1NUUmUHoycOseNV2p+AxSBZC4z4WkfBk4y2MYKDAxhzcPBprYIxJWX/+DF4YwLALDgYNzhIYN9UQVUHPjWEo79RUOJ8sQCz2USbr733UJXzzUF8tbJxpi1LkMterZj0OpNgvIC6MrSR068=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=X1EsEyNZnkOyaVNvd8Mg0lN9AaMmAMfmwUfj820YbVHOchJsb9zn1TPpjn6I1K4+IPJTsqRDGXAw0z8X2iIXgDLkRm/uzqj4Lj/NKXdkav4owhG92ZZ2hcFIWJj5rnPXW+oj32dSG6dnj2F4xkfJqzNslVsnHv7JSLVM9cbi2LM=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=d4aFyNK2eEo+hfjerJ4l3rF0gDN4EAqqe+evtK8d2h8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796666782763827.3119585285586;
	Mon, 7 Dec 2026 10:06:22 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	Eric Biggers <ebiggers@kernel.org>
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] lib/crypto: tests: Add KUnit test suite for Adiantum
Date: Mon,  7 Dec 2026 10:06:01 -0800
Message-ID: <20261207180601.58663-3-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207180601.58663-1-laveeshb@laveeshbansal.com>
References: <20261207180601.58663-1-laveeshb@laveeshbansal.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External

Add a KUnit test for the Adiantum library. Its vectors are SHA-256
hashes of ciphertexts from the Python reference implementation of
Adiantum, generated by scripts/crypto/gen-adiantum-testvecs.py.

Signed-off-by: Laveesh Bansal <laveeshb@laveeshbansal.com>
---
Notes:

I ran the suite in QEMU on the following setups. It passed on all.
 - arm64 and x86_64 with KASAN, lockdep and DEBUG_LIST
 - i386 (with HIGHMEM)
 - s390x

 lib/crypto/.kunitconfig                 |   1 +
 lib/crypto/tests/Kconfig                |   9 +
 lib/crypto/tests/Makefile               |   1 +
 lib/crypto/tests/adiantum-testvecs.h    | 225 ++++++++++++++++++++++++
 lib/crypto/tests/adiantum_kunit.c       | 166 +++++++++++++++++
 scripts/crypto/gen-adiantum-testvecs.py |  66 +++++++
 6 files changed, 468 insertions(+)
 create mode 100644 lib/crypto/tests/adiantum-testvecs.h
 create mode 100644 lib/crypto/tests/adiantum_kunit.c
 create mode 100755 scripts/crypto/gen-adiantum-testvecs.py

diff --git a/lib/crypto/.kunitconfig b/lib/crypto/.kunitconfig
index 6f218cd2d0c3b..a309125b14602 100644
--- a/lib/crypto/.kunitconfig
+++ b/lib/crypto/.kunitconfig
@@ -2,6 +2,7 @@ CONFIG_KUNIT=y
 
 CONFIG_CRYPTO_LIB_ENABLE_ALL_FOR_KUNIT=y
 
+CONFIG_CRYPTO_LIB_ADIANTUM_KUNIT_TEST=y
 CONFIG_CRYPTO_LIB_AES_CBC_MACS_KUNIT_TEST=y
 CONFIG_CRYPTO_LIB_AES_CCM_KUNIT_TEST=y
 CONFIG_CRYPTO_LIB_AES_GCM_KUNIT_TEST=y
diff --git a/lib/crypto/tests/Kconfig b/lib/crypto/tests/Kconfig
index 67026ef1e8f66..68f17a6c6d348 100644
--- a/lib/crypto/tests/Kconfig
+++ b/lib/crypto/tests/Kconfig
@@ -1,5 +1,13 @@
 # SPDX-License-Identifier: GPL-2.0-or-later
 
+config CRYPTO_LIB_ADIANTUM_KUNIT_TEST
+	tristate "KUnit tests for Adiantum" if !KUNIT_ALL_TESTS
+	depends on KUNIT && CRYPTO_LIB_ADIANTUM
+	default KUNIT_ALL_TESTS
+	select CRYPTO_LIB_SHA256
+	help
+	  KUnit tests for the Adiantum library.
+
 config CRYPTO_LIB_AES_CBC_MACS_KUNIT_TEST
 	tristate "KUnit tests for AES-CMAC, AES-XCBC-MAC, and AES-CBC-MAC" if !KUNIT_ALL_TESTS
 	depends on KUNIT && CRYPTO_LIB_AES_CBC_MACS
@@ -171,6 +179,7 @@ config CRYPTO_LIB_SM3_KUNIT_TEST
 config CRYPTO_LIB_ENABLE_ALL_FOR_KUNIT
 	tristate "Enable all crypto library code for KUnit tests"
 	depends on KUNIT
+	select CRYPTO_LIB_ADIANTUM
 	select CRYPTO_LIB_AES_CBC
 	select CRYPTO_LIB_AES_CBC_MACS
 	select CRYPTO_LIB_AES_CCM
diff --git a/lib/crypto/tests/Makefile b/lib/crypto/tests/Makefile
index f639d76a8fb73..94b4bf38d5dfb 100644
--- a/lib/crypto/tests/Makefile
+++ b/lib/crypto/tests/Makefile
@@ -1,5 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0-or-later
 
+obj-$(CONFIG_CRYPTO_LIB_ADIANTUM_KUNIT_TEST) += adiantum_kunit.o
 obj-$(CONFIG_CRYPTO_LIB_AES_CBC_MACS_KUNIT_TEST) += aes_cbc_macs_kunit.o
 obj-$(CONFIG_CRYPTO_LIB_AES_CCM_KUNIT_TEST) += aes_ccm_kunit.o
 obj-$(CONFIG_CRYPTO_LIB_AES_GCM_KUNIT_TEST) += aes_gcm_kunit.o
diff --git a/lib/crypto/tests/adiantum-testvecs.h b/lib/crypto/tests/adiantum-testvecs.h
new file mode 100644
index 0000000000000..ecbe312ef4bcb
--- /dev/null
+++ b/lib/crypto/tests/adiantum-testvecs.h
@@ -0,0 +1,225 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/* This file was generated by: ./scripts/crypto/gen-adiantum-testvecs.py */
+
+static const struct {
+	int nrounds;
+	size_t len;
+	u8 ctext_sha256[SHA256_DIGEST_SIZE];
+} adiantum_test_vectors[] = {
+	{ 12, 16, {
+		0x55, 0x47, 0x14, 0x6f, 0x8c, 0x37, 0x6e, 0xfd,
+		0x40, 0x4e, 0x55, 0xbc, 0x60, 0x31, 0xdd, 0x9e,
+		0x37, 0x75, 0x6a, 0x61, 0xa7, 0xa0, 0x3d, 0x26,
+		0x1f, 0x54, 0xd8, 0x33, 0xab, 0xd5, 0x05, 0x22,
+	} },
+	{ 12, 17, {
+		0xa0, 0x12, 0x3d, 0x50, 0x26, 0xbf, 0x77, 0xb1,
+		0x99, 0xb7, 0x76, 0x70, 0xb9, 0xea, 0x54, 0xcf,
+		0x22, 0x08, 0xd9, 0xa0, 0x89, 0xeb, 0x1f, 0xab,
+		0x07, 0x38, 0xc8, 0xa0, 0x02, 0x2f, 0x22, 0x05,
+	} },
+	{ 12, 31, {
+		0xdb, 0xe2, 0x59, 0xb4, 0x1b, 0x60, 0x0f, 0x7b,
+		0x3d, 0xbe, 0xec, 0x92, 0x2e, 0x3e, 0xff, 0x5c,
+		0x93, 0x94, 0xc0, 0x84, 0x4e, 0x5a, 0xa3, 0x30,
+		0x46, 0x63, 0x4b, 0x32, 0x88, 0x05, 0xea, 0xe0,
+	} },
+	{ 12, 32, {
+		0x31, 0xcd, 0xe3, 0x0a, 0x58, 0xc0, 0xc8, 0x86,
+		0x57, 0x39, 0xcc, 0x0b, 0xde, 0x87, 0x47, 0x09,
+		0xf0, 0xfe, 0x5c, 0x48, 0xf0, 0xb6, 0x56, 0x9a,
+		0x07, 0xec, 0x9c, 0x3c, 0x97, 0xe9, 0x2b, 0x69,
+	} },
+	{ 12, 33, {
+		0x62, 0xc6, 0x2c, 0x7a, 0xe5, 0xec, 0xc3, 0x6f,
+		0xae, 0xf0, 0x59, 0xa1, 0x12, 0x9e, 0xdb, 0xcf,
+		0x22, 0xfa, 0x96, 0xab, 0xe6, 0x8b, 0x5c, 0x1a,
+		0x4e, 0xf5, 0xa4, 0x19, 0xa2, 0x17, 0x87, 0x10,
+	} },
+	{ 12, 63, {
+		0xf3, 0x72, 0x94, 0xb0, 0xe4, 0x7c, 0xad, 0x5a,
+		0x17, 0x33, 0xc9, 0x69, 0x7e, 0xc2, 0x5e, 0x0a,
+		0x6b, 0x5a, 0x76, 0x5e, 0x22, 0xc9, 0x65, 0x56,
+		0x4e, 0x34, 0x11, 0xf0, 0xfa, 0x69, 0x82, 0x2b,
+	} },
+	{ 12, 64, {
+		0x2b, 0xbb, 0xd7, 0xa6, 0xd3, 0x6d, 0x99, 0xe5,
+		0xe1, 0xa0, 0x0f, 0x90, 0x67, 0x2c, 0x71, 0x8d,
+		0x6b, 0x09, 0xb3, 0x1c, 0x0f, 0x94, 0x1a, 0xc3,
+		0x3d, 0xa4, 0x78, 0x00, 0xbe, 0x37, 0x47, 0x28,
+	} },
+	{ 12, 65, {
+		0x3e, 0x39, 0x32, 0x7e, 0xaf, 0x91, 0xa8, 0x20,
+		0x5d, 0x97, 0xec, 0xab, 0x03, 0x71, 0x59, 0xeb,
+		0xfe, 0xaa, 0x56, 0xf1, 0x3e, 0x15, 0x89, 0xc7,
+		0x0a, 0x48, 0x28, 0x80, 0xf5, 0x44, 0xe2, 0xb7,
+	} },
+	{ 12, 80, {
+		0x5a, 0x42, 0xd2, 0x8d, 0x20, 0x3f, 0x56, 0x7f,
+		0x5f, 0xb1, 0xe2, 0x28, 0x2a, 0x96, 0x9f, 0xc8,
+		0x02, 0x1d, 0x89, 0x9e, 0x5b, 0x34, 0x6a, 0x0c,
+		0xc9, 0x19, 0x49, 0xeb, 0x7f, 0x08, 0x7b, 0x76,
+	} },
+	{ 12, 144, {
+		0xc2, 0x03, 0x3c, 0x03, 0x2e, 0x5a, 0x14, 0x1b,
+		0xde, 0x5f, 0x1f, 0xa1, 0x5e, 0xa2, 0xbb, 0xc1,
+		0xee, 0x25, 0x1c, 0xec, 0xc7, 0x5d, 0x74, 0x8f,
+		0xf3, 0xe2, 0x72, 0x06, 0x96, 0x64, 0x55, 0x38,
+	} },
+	{ 12, 145, {
+		0xb5, 0xeb, 0x52, 0xed, 0xb6, 0xa8, 0x31, 0xfa,
+		0x17, 0x2d, 0x66, 0xaf, 0x84, 0x56, 0x1f, 0x9a,
+		0xe3, 0xbe, 0x7d, 0xf1, 0x5a, 0x95, 0x6b, 0xa4,
+		0x5d, 0x09, 0xf4, 0xbe, 0xb8, 0xf7, 0x25, 0x5f,
+	} },
+	{ 12, 512, {
+		0x93, 0xe2, 0xae, 0xc9, 0xe2, 0xd8, 0x6f, 0x6c,
+		0xdf, 0x46, 0x1c, 0xf6, 0xb1, 0x95, 0x42, 0x1c,
+		0xa4, 0x7e, 0xc4, 0x11, 0x44, 0xe6, 0xab, 0x76,
+		0xee, 0xa3, 0xe2, 0x26, 0x57, 0xbf, 0x1d, 0x63,
+	} },
+	{ 12, 1024, {
+		0xfd, 0xe7, 0x6c, 0x61, 0x64, 0x1c, 0x52, 0x1b,
+		0xf3, 0xf6, 0xac, 0xb3, 0x9f, 0x47, 0x8d, 0x83,
+		0xba, 0xd1, 0xa1, 0x38, 0x2b, 0x36, 0xd6, 0x31,
+		0xcf, 0x05, 0x50, 0xb4, 0x5f, 0x32, 0x35, 0xad,
+	} },
+	{ 12, 1039, {
+		0x9e, 0x0e, 0xc2, 0xd9, 0x61, 0x3d, 0x91, 0x21,
+		0xbd, 0x88, 0xef, 0xd0, 0xdf, 0x90, 0x51, 0x87,
+		0xd8, 0x7d, 0x5f, 0xda, 0x07, 0x31, 0x3f, 0x4e,
+		0x4d, 0xf7, 0xae, 0x66, 0x42, 0xd9, 0x6e, 0x3d,
+	} },
+	{ 12, 1040, {
+		0x1f, 0xa7, 0x41, 0xec, 0x1a, 0x87, 0x73, 0x26,
+		0xe6, 0x27, 0xc9, 0x3c, 0x9e, 0x3d, 0x2e, 0x2a,
+		0xb7, 0xf4, 0x05, 0x7a, 0x29, 0x16, 0xda, 0x18,
+		0x2e, 0x50, 0x50, 0x83, 0x8e, 0xc8, 0x4a, 0x29,
+	} },
+	{ 12, 1041, {
+		0x04, 0xaf, 0x6f, 0x5d, 0x88, 0xde, 0x9f, 0x25,
+		0xbd, 0xa8, 0x51, 0x69, 0x24, 0xe7, 0x47, 0x2a,
+		0x40, 0xeb, 0x17, 0x21, 0x71, 0x4b, 0xcd, 0x1f,
+		0x83, 0x95, 0xfd, 0x8a, 0x22, 0x69, 0x86, 0x2b,
+	} },
+	{ 12, 2064, {
+		0xf1, 0xb6, 0x1f, 0xe4, 0xe1, 0xd2, 0x70, 0x74,
+		0x1a, 0xa9, 0xea, 0x0b, 0xbc, 0x86, 0x8a, 0x08,
+		0xf0, 0x75, 0x95, 0xfd, 0xf6, 0xb2, 0x83, 0xb5,
+		0xc5, 0x0f, 0x74, 0xd2, 0x3a, 0x44, 0x37, 0x51,
+	} },
+	{ 12, 4096, {
+		0x68, 0x5b, 0x17, 0xcd, 0x0b, 0x8b, 0x1e, 0xc2,
+		0x4e, 0x23, 0x32, 0x7c, 0x84, 0x59, 0xc6, 0xd8,
+		0xcc, 0xac, 0xb1, 0x92, 0xf6, 0x2e, 0x0a, 0x78,
+		0x5e, 0x20, 0x60, 0x25, 0x51, 0xef, 0x5a, 0x23,
+	} },
+	{ 20, 16, {
+		0x66, 0x4c, 0x34, 0x72, 0x2f, 0xaf, 0x62, 0x92,
+		0xdc, 0x2a, 0xd9, 0x3b, 0x02, 0x43, 0x5e, 0xbc,
+		0xab, 0x7e, 0xab, 0x5a, 0x5b, 0x13, 0xdd, 0xf3,
+		0x1e, 0x1b, 0x79, 0x56, 0x5b, 0x75, 0x57, 0x7f,
+	} },
+	{ 20, 17, {
+		0xa8, 0xa9, 0x71, 0x1b, 0xaa, 0xc8, 0x05, 0x5c,
+		0x39, 0xcf, 0xcd, 0x9c, 0x78, 0xdb, 0xdc, 0x55,
+		0x91, 0x65, 0x26, 0xb8, 0xab, 0x2b, 0x2f, 0x14,
+		0x6e, 0x11, 0xdb, 0xbc, 0x3f, 0x94, 0x30, 0x31,
+	} },
+	{ 20, 31, {
+		0x8d, 0xfd, 0x4c, 0xcc, 0x99, 0x50, 0x75, 0x94,
+		0x79, 0xc8, 0xeb, 0xc7, 0x70, 0x55, 0x34, 0xf9,
+		0x94, 0xc5, 0x9d, 0xa2, 0xd9, 0x54, 0x4d, 0x77,
+		0x83, 0xf9, 0xbe, 0x36, 0x5a, 0x0b, 0x88, 0x34,
+	} },
+	{ 20, 32, {
+		0x50, 0xf3, 0x33, 0x75, 0xb1, 0x20, 0x28, 0xd6,
+		0x33, 0xf1, 0x40, 0x8f, 0xa4, 0x8d, 0x0f, 0xef,
+		0x80, 0xe9, 0xfa, 0x46, 0xc2, 0x47, 0x6b, 0x54,
+		0x3e, 0x9a, 0x7d, 0x1f, 0xcd, 0xad, 0x68, 0x51,
+	} },
+	{ 20, 33, {
+		0x7a, 0x32, 0x11, 0x17, 0x8b, 0x46, 0xfd, 0x50,
+		0x4c, 0x6d, 0x6f, 0xe7, 0xa7, 0xa4, 0xba, 0xa9,
+		0xea, 0xda, 0xc7, 0x5e, 0xaf, 0x5a, 0x21, 0x81,
+		0x84, 0xac, 0xa1, 0xd2, 0x05, 0xca, 0xf0, 0x2f,
+	} },
+	{ 20, 63, {
+		0x58, 0xd7, 0xd0, 0x16, 0x50, 0x70, 0x42, 0x81,
+		0x92, 0xe0, 0x52, 0xaf, 0x3c, 0x51, 0x96, 0x23,
+		0x74, 0x0b, 0x3a, 0x48, 0x8e, 0xf2, 0xaf, 0x52,
+		0x07, 0x85, 0xdd, 0xf6, 0x43, 0x05, 0x40, 0x83,
+	} },
+	{ 20, 64, {
+		0xfd, 0x78, 0xa0, 0xd2, 0x08, 0x88, 0xb6, 0x0b,
+		0x31, 0xa2, 0xc5, 0x88, 0xa6, 0xd5, 0x15, 0xad,
+		0x85, 0x61, 0xa9, 0x04, 0x11, 0x61, 0x51, 0xb8,
+		0xba, 0x31, 0xcc, 0x2f, 0x9f, 0x12, 0xf7, 0x02,
+	} },
+	{ 20, 65, {
+		0x36, 0x4d, 0x47, 0x31, 0xd5, 0x95, 0x66, 0x9f,
+		0x8d, 0xfe, 0xbb, 0x98, 0x08, 0xce, 0x7d, 0x72,
+		0x7b, 0xb5, 0xba, 0x5f, 0x15, 0x1f, 0x6b, 0x80,
+		0x36, 0xfa, 0x27, 0x54, 0x2d, 0xcb, 0x74, 0x15,
+	} },
+	{ 20, 80, {
+		0x02, 0xa0, 0xb7, 0x39, 0x8b, 0xf4, 0x21, 0x7c,
+		0xd1, 0xa3, 0x70, 0x17, 0xe6, 0x5c, 0xfe, 0x7c,
+		0x72, 0x97, 0x0d, 0x7d, 0x83, 0xa8, 0x7c, 0x51,
+		0xee, 0x34, 0x36, 0x44, 0xf8, 0x04, 0x25, 0xd3,
+	} },
+	{ 20, 144, {
+		0xfa, 0xcf, 0xf0, 0x8f, 0xd5, 0x6b, 0xd8, 0x8c,
+		0x2d, 0x0b, 0x1a, 0xd3, 0x6d, 0x23, 0x39, 0x66,
+		0xe3, 0x73, 0xb8, 0x0d, 0x8b, 0xec, 0x3a, 0x15,
+		0x68, 0x1b, 0x91, 0xd6, 0x44, 0x22, 0x5f, 0x58,
+	} },
+	{ 20, 145, {
+		0x1d, 0x0c, 0x91, 0x86, 0xd0, 0x20, 0xad, 0xfe,
+		0xea, 0x73, 0x4c, 0xe4, 0x59, 0x39, 0xb2, 0xb3,
+		0xa5, 0x65, 0xe1, 0x05, 0x3d, 0x43, 0x7f, 0x9c,
+		0x3d, 0x43, 0x6e, 0xdb, 0x5d, 0x77, 0x19, 0xf6,
+	} },
+	{ 20, 512, {
+		0x12, 0xf5, 0x65, 0x05, 0x3e, 0x9f, 0xdc, 0x5d,
+		0x37, 0x8d, 0x7d, 0x02, 0xf7, 0xa9, 0xf9, 0xa7,
+		0x6c, 0xb5, 0xf3, 0xb3, 0x09, 0x8e, 0xf7, 0x40,
+		0x43, 0x14, 0xba, 0x85, 0x07, 0x1c, 0x39, 0x5f,
+	} },
+	{ 20, 1024, {
+		0xf5, 0x07, 0x74, 0x42, 0x7a, 0x42, 0x94, 0xfd,
+		0x15, 0x00, 0xf1, 0x08, 0x80, 0x1c, 0x95, 0xe7,
+		0x37, 0x1a, 0x38, 0x33, 0xf3, 0x32, 0xea, 0x0c,
+		0xf0, 0x00, 0x7f, 0xf8, 0x0d, 0xbb, 0xcc, 0x37,
+	} },
+	{ 20, 1039, {
+		0x8b, 0x76, 0x51, 0x40, 0xe1, 0x8e, 0xb1, 0x52,
+		0xac, 0x67, 0x4b, 0xd1, 0xb8, 0x60, 0x55, 0x87,
+		0xc6, 0x44, 0xd1, 0xb6, 0x87, 0x8b, 0x60, 0xc0,
+		0x22, 0x93, 0x50, 0x75, 0x95, 0x11, 0x07, 0xd3,
+	} },
+	{ 20, 1040, {
+		0x85, 0x87, 0xa3, 0x76, 0x62, 0xd6, 0xc7, 0xfa,
+		0x9c, 0x78, 0x17, 0x7b, 0xcd, 0xc8, 0x80, 0x71,
+		0xf1, 0x94, 0x05, 0x04, 0x24, 0x38, 0xba, 0x0b,
+		0x85, 0x80, 0x87, 0x7f, 0x14, 0x4f, 0x65, 0x7d,
+	} },
+	{ 20, 1041, {
+		0x4c, 0x60, 0xc7, 0xe5, 0xd2, 0xdd, 0xd1, 0x82,
+		0x89, 0xac, 0xde, 0xbb, 0x0a, 0x34, 0xe3, 0xab,
+		0xea, 0x71, 0xbb, 0xd0, 0xcd, 0x65, 0x15, 0x88,
+		0xc4, 0xe9, 0x59, 0x2f, 0x56, 0xe6, 0xac, 0xb9,
+	} },
+	{ 20, 2064, {
+		0x06, 0x61, 0x34, 0xd0, 0x7f, 0xc2, 0x44, 0xc1,
+		0xab, 0x8c, 0x36, 0xf4, 0x73, 0x08, 0xb0, 0xcb,
+		0x61, 0xaa, 0xcd, 0xac, 0x3c, 0xb6, 0x0e, 0xea,
+		0xb5, 0xc2, 0xbc, 0x99, 0xe0, 0x08, 0x7e, 0xb9,
+	} },
+	{ 20, 4096, {
+		0x10, 0x1f, 0x54, 0x9c, 0x42, 0xd7, 0x34, 0x5a,
+		0xf1, 0x11, 0x3b, 0x20, 0x60, 0x9b, 0xd4, 0x56,
+		0xc6, 0xb4, 0xc3, 0x94, 0x55, 0xcb, 0x27, 0x69,
+		0x5a, 0xe3, 0x48, 0x9d, 0xec, 0xc7, 0x18, 0x9b,
+	} },
+};
diff --git a/lib/crypto/tests/adiantum_kunit.c b/lib/crypto/tests/adiantum_kunit.c
new file mode 100644
index 0000000000000..4bfb2b2f864dd
--- /dev/null
+++ b/lib/crypto/tests/adiantum_kunit.c
@@ -0,0 +1,166 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+#include <crypto/internal/adiantum.h>
+#include <crypto/sha2.h>
+#include <kunit/test.h>
+#include "adiantum-testvecs.h"
+#include "test-utils.h"
+
+#define MAX_LEN 5000
+
+/* Generate the inputs of a test vector. Changing this breaks the vectors. */
+static void gen_inputs(int nrounds, size_t len, u8 raw_key[ADIANTUM_KEY_SIZE],
+		       u8 tweak[ADIANTUM_TWEAK_SIZE], u8 *plaintext)
+{
+	random_seed = ((u64)nrounds << 16) | len;
+	rand_bytes(raw_key, ADIANTUM_KEY_SIZE);
+	rand_bytes(tweak, ADIANTUM_TWEAK_SIZE);
+	rand_bytes(plaintext, len);
+}
+
+static void test_vectors(struct kunit *test)
+{
+	struct adiantum_key *key = alloc_buf(test, sizeof(*key));
+
+	for (size_t i = 0; i < ARRAY_SIZE(adiantum_test_vectors); i++) {
+		const int nrounds = adiantum_test_vectors[i].nrounds;
+		const size_t len = adiantum_test_vectors[i].len;
+		u8 raw_key[ADIANTUM_KEY_SIZE], tweak[ADIANTUM_TWEAK_SIZE];
+		u8 *plaintext = alloc_guarded_buf(test, len);
+		u8 *ciphertext = alloc_guarded_buf(test, len);
+		u8 *decrypted = alloc_guarded_buf(test, len);
+		u8 digest[SHA256_DIGEST_SIZE];
+
+		gen_inputs(nrounds, len, raw_key, tweak, plaintext);
+		adiantum_preparekey(key, raw_key, nrounds);
+
+		adiantum_encrypt(ciphertext, plaintext, len, tweak, key);
+		sha256(ciphertext, len, digest);
+		KUNIT_ASSERT_MEMEQ_MSG(test, digest,
+				       adiantum_test_vectors[i].ctext_sha256,
+				       SHA256_DIGEST_SIZE,
+				       "encrypt: nrounds=%d len=%zu", nrounds,
+				       len);
+
+		adiantum_decrypt(decrypted, ciphertext, len, tweak, key);
+		KUNIT_ASSERT_MEMEQ_MSG(test, decrypted, plaintext, len,
+				       "decrypt: nrounds=%d len=%zu", nrounds,
+				       len);
+	}
+}
+
+static void test_in_place(struct kunit *test)
+{
+	struct adiantum_key *key = alloc_buf(test, sizeof(*key));
+	u8 *plaintext = alloc_buf(test, MAX_LEN);
+	u8 *expected = alloc_buf(test, MAX_LEN);
+	u8 *buf = alloc_buf(test, MAX_LEN);
+
+	for (size_t len = ADIANTUM_MIN_LEN; len <= MAX_LEN;
+	     len += (len < 300 ? 1 : 67)) {
+		const int nrounds = (len % 2) ? 12 : 20;
+		u8 raw_key[ADIANTUM_KEY_SIZE], tweak[ADIANTUM_TWEAK_SIZE];
+
+		gen_inputs(nrounds, len, raw_key, tweak, plaintext);
+		adiantum_preparekey(key, raw_key, nrounds);
+
+		adiantum_encrypt(expected, plaintext, len, tweak, key);
+		memcpy(buf, plaintext, len);
+		adiantum_encrypt(buf, buf, len, tweak, key);
+		KUNIT_ASSERT_MEMEQ_MSG(test, buf, expected, len,
+				       "encrypt: len=%zu", len);
+
+		adiantum_decrypt(buf, buf, len, tweak, key);
+		KUNIT_ASSERT_MEMEQ_MSG(test, buf, plaintext, len,
+				       "decrypt: len=%zu", len);
+	}
+}
+
+static void hash_in_pieces(struct adiantum_ctx *ctx,
+			   const struct adiantum_key *key, const u8 *data,
+			   size_t len)
+{
+	for (size_t pos = 0; pos < len;) {
+		size_t n = min(len - pos, (size_t)1 + rand32() % 150);
+
+		adiantum_hash_update(ctx, key, &data[pos], n);
+		pos += n;
+	}
+}
+
+static void crypt_in_pieces(struct kunit *test, const struct adiantum_key *key,
+			    u8 *dst, const u8 *src, size_t len, const u8 *tweak,
+			    bool enc)
+{
+	const size_t bulk_len = len - ADIANTUM_MIN_LEN;
+	const size_t stream_len = (rand32() & 1) ? adiantum_stream_len(len) :
+						    len - ADIANTUM_MIN_LEN;
+	struct adiantum_ctx ctx;
+
+	/* Poison the state to expose a field that is never initialized */
+	memset(&ctx, 0xff, sizeof(ctx));
+	adiantum_begin(&ctx, key, tweak, len);
+	hash_in_pieces(&ctx, key, src, bulk_len);
+	adiantum_start_stream(&ctx, key, &src[bulk_len], enc);
+	for (size_t pos = 0; bulk_len && pos < stream_len;) {
+		size_t n = min(stream_len - pos,
+			       (size_t)CHACHA_BLOCK_SIZE * (1 + rand32() % 8));
+
+		adiantum_stream_crypt(&ctx, key, &dst[pos], &src[pos], n);
+		pos += n;
+	}
+	hash_in_pieces(&ctx, key, dst, bulk_len);
+	adiantum_finish(&ctx, key, &dst[bulk_len]);
+	if (bulk_len)
+		KUNIT_ASSERT_NULL(test, memchr_inv(&ctx.chacha, 0,
+						   sizeof(ctx.chacha)));
+}
+
+static void test_incremental(struct kunit *test)
+{
+	struct adiantum_key *key = alloc_buf(test, sizeof(*key));
+	u8 *plaintext = alloc_buf(test, MAX_LEN);
+	u8 *expected = alloc_buf(test, MAX_LEN);
+
+	for (size_t len = ADIANTUM_MIN_LEN; len <= MAX_LEN;
+	     len += (len < 300 ? 1 : 67)) {
+		const int nrounds = (len % 2) ? 12 : 20;
+		u8 raw_key[ADIANTUM_KEY_SIZE], tweak[ADIANTUM_TWEAK_SIZE];
+		u8 *dst = alloc_guarded_buf(test, len);
+
+		gen_inputs(nrounds, len, raw_key, tweak, plaintext);
+		adiantum_preparekey(key, raw_key, nrounds);
+
+		KUNIT_ASSERT_GE(test, adiantum_stream_len(len),
+				len - ADIANTUM_MIN_LEN);
+		KUNIT_ASSERT_LE(test, adiantum_stream_len(len), len);
+
+		adiantum_encrypt(expected, plaintext, len, tweak, key);
+		crypt_in_pieces(test, key, dst, plaintext, len, tweak, true);
+		KUNIT_ASSERT_MEMEQ_MSG(test, dst, expected, len,
+				       "encrypt: len=%zu", len);
+
+		adiantum_decrypt(expected, dst, len, tweak, key);
+		crypt_in_pieces(test, key, dst, dst, len, tweak, false);
+		KUNIT_ASSERT_MEMEQ_MSG(test, dst, expected, len,
+				       "decrypt: len=%zu", len);
+		KUNIT_ASSERT_MEMEQ_MSG(test, dst, plaintext, len,
+				       "round trip: len=%zu", len);
+	}
+}
+
+static struct kunit_case adiantum_test_cases[] = {
+	KUNIT_CASE(test_vectors),
+	KUNIT_CASE(test_in_place),
+	KUNIT_CASE(test_incremental),
+	{},
+};
+
+static struct kunit_suite adiantum_test_suite = {
+	.name = "adiantum",
+	.test_cases = adiantum_test_cases,
+};
+kunit_test_suite(adiantum_test_suite);
+
+MODULE_DESCRIPTION("KUnit tests for Adiantum");
+MODULE_IMPORT_NS("CRYPTO_INTERNAL");
+MODULE_LICENSE("GPL");
diff --git a/scripts/crypto/gen-adiantum-testvecs.py b/scripts/crypto/gen-adiantum-testvecs.py
new file mode 100755
index 0000000000000..6a4ba3cc468e9
--- /dev/null
+++ b/scripts/crypto/gen-adiantum-testvecs.py
@@ -0,0 +1,66 @@
+#!/usr/bin/env python3
+# SPDX-License-Identifier: GPL-2.0-or-later
+#
+# Script that generates lib/crypto/tests/adiantum-testvecs.h.
+#
+# Requires the Python reference implementation of Adiantum from
+# https://github.com/google/adiantum (its python/ directory, with the
+# dependencies it needs).  Pass the path of that directory as the argument.
+# The header is written to standard output.
+
+import hashlib
+import os
+import sys
+
+sys.path.insert(0, sys.argv[1])
+import adiantum
+
+NROUNDS = (12, 20)
+LENS = (16, 17, 31, 32, 33, 63, 64, 65, 80, 144, 145, 512, 1024, 1039, 1040,
+        1041, 2064, 4096)
+
+
+class Rng:
+    def __init__(self, seed):
+        self.seed = seed
+
+    def bytes(self, length):
+        out = []
+        for _ in range(length):
+            self.seed = (self.seed * 25214903917 + 11) % 2**48
+            out.append((self.seed >> 16) % 256)
+        return bytes(out)
+
+
+def encrypt(nrounds, key, tweak, plaintext):
+    cipher = adiantum.Adiantum()
+    cipher.choose_variant(lambda v: v["streamcipher"]["rounds"] == nrounds)
+    ciphertext = cipher.encrypt(plaintext, key=key, tweak=tweak)
+    assert cipher.decrypt(ciphertext, key=key, tweak=tweak) == plaintext
+    return ciphertext
+
+
+print("/* SPDX-License-Identifier: GPL-2.0-or-later */")
+print("/* This file was generated by: ./scripts/crypto/%s */" %
+      os.path.basename(sys.argv[0]))
+print()
+print("static const struct {")
+print("\tint nrounds;")
+print("\tsize_t len;")
+print("\tu8 ctext_sha256[SHA256_DIGEST_SIZE];")
+print("} adiantum_test_vectors[] = {")
+for nrounds in NROUNDS:
+    for length in LENS:
+        # The same inputs as gen_inputs() in adiantum_kunit.c
+        rng = Rng((nrounds << 16) | length)
+        key = rng.bytes(32)
+        tweak = rng.bytes(32)
+        plaintext = rng.bytes(length)
+        ciphertext = encrypt(nrounds, key, tweak, plaintext)
+        digest = hashlib.sha256(ciphertext).digest()
+        print("\t{ %d, %d, {" % (nrounds, length))
+        for i in range(0, 32, 8):
+            row = ", ".join("0x%02x" % b for b in digest[i:i + 8])
+            print("\t\t" + row + ",")
+        print("\t} },")
+print("};")
-- 
2.43.0

