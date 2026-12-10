Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866402;
	b=5RNveNFZ81UUcXRyMZYA579AlsIi6kgL/B8V5NiX0z6oXmy7oiFLaLbt2eCydUZno8gc
	 MpRkyegD7JsTcjzNO0E5E94umnSPoEZ8uE7bI0OVcsVqh0NKzZhljtk0On0zWshmSAr8Y
	 L463ZzR2fpBBl8PoG9+zszqYdy+g5w1qTZcmxDMucX3ojksGW1gYgI+pqqti7O+4o9ej0
	 bYAQOlFVtDhq74NRydm9Y8wTZgTRxSCycE+eXCW0RO10mK5/2wVErqld3RpeE4EU2kOdn
	 mZlr+LNop4FuxGhyNYJFKOhzVyUaC4h5vNbZydbzwW6uIFooRVebtxzjguekSnfz3aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866402;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version;
	bh=o7ymza0A7OHAphQNaIDVl/OnLFsRP41+lpdEYDoX+NE=;
	b=t4YR5cNMFsQaoATVn763kxBALb6Es8DbhrvD/S/pVC6kocw3sTSPt3NS/bJUw4UP+Cga
	 Z5/NyMu5MhnSbzA1HWRlXgL+nNSyP8pHJQdzKEpd9Ho7tvDKokBiPWKzrEu6B3UEZZFM6
	 5U4EjekadIoYEuroNnEnzJ1ViuyJWjf6IY41tuQB4lzMof452ECOY2DAtdedJK0jfZilC
	 SNBpw4klzfyMr5Jgka5T8uljusnnhxaDOBMKfLg/1L1a+6U5yE4awvT/JdNcDDcCKw/EB
	 tlgOzaqD4xx85lZ626PQt3bdkho2lsrSlcxvVQzjtM6kN11L4OZHqEv+nsMNhBjYTmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=hrcaFGdc;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13BD2606A31D
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 01:33:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13BD2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=hrcaFGdc
Received: from pps.filterd (m0528007.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9MXHQu2061959
	for <linux-crypto@vger.kernel.org>; Wed, 9 Dec 2026 17:33:21 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=o7ymza0A7OHAphQNaIDVl/OnLFsRP41+lpdEY
	DoX+NE=; b=hrcaFGdcZTEmHCKOBvaWrehV72ZAQ+PCiGmu2wDxzRjvtFRL6uwe+
	WN0c1aFwCuvZWZ9ie88fiSO1PUjqpwrxp8rfW3XvQW9uV2wAMm3TsdYOjACANEck
	Jx4mqjCYIqQVLRb+STEnly6iHiccLPqAZGQU61JirWXmVroRdKUSmhl3+RqOT9t9
	CjP7duCKLFYtZc3Y1vddtUGOCV/0SOBxqHPZD/yLzB1a/r7xhFCmj+7dVM+vT9J7
	YzNZUr8ScQPXeQhiqwGsDJn78vWVXDNDB5xNdn0alNM3GzqP9XQbRhTdspeovfJu
	3/oJn2dLm1TjbuGDGbyg9L7+22/YPZfiw==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jffvss2m8-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 17:33:21 -0800 (PST)
Received: from twshared53479.51.prn1.facebook.com (2620:10d:c0a8:fe::f072) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 01:33:20 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id 7B4453122B647; Wed,  9 Dec 2026 17:33:19 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: Herbert Xu <herbert@gondor.apana.org.au>, <davem@davemloft.net>
CC: <dhowells@redhat.com>, <jarkko@kernel.org>, <linux-crypto@vger.kernel.org>,
        <keyrings@vger.kernel.org>
Subject: [PATCH 1/1] crypto: af_alg: Require Read permission for keys used by hashes
Date: Wed, 9 Dec 2026 17:33:16 -0800
Message-ID: <20261210013316.3475918-2-jamesburton@meta.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261210013316.3475918-1-jamesburton@meta.com>
References: <20261210013316.3475918-1-jamesburton@meta.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAwNSBTYWx0ZWRfX8sywybQZoGzN
 6Hes7D7mZ/Dzu9ppxmKsv3Y47E+fh/NXBAXgrQdremKzLTZqtmPfU+jOI6WGg+n9C2AabNy4joh
 vo9ajDi0l2y0w1RxM++DQwqJsR8S55smiztGRRSpo3yb0T6lzEDXSDlF9pZpdF9+R5t3rKLR1+N
 Bz71AnXSl6uf9kwXqVy3aPRhUOOZ819Sm/RqMhf+DEaNpE1UXrMJmwu6kbg1VMjgjbVhY/Xn60V
 SbYP42mA4+3DjPgDT0cQ3ZvKir+YXwJlB6R6HrNm1n4GJKeKbIqBDarg+Xbd+y6AWb6LXe8Cw2q
 0KgbL/0ed8x/fARgcVBFSR90hfSEBLBLnbgMwKDzIbYGsEXXKIqf8kAeVEubyjDdP4QrpQDrY7A
 TZTmUscIgjoNl/Ytg6w/NfyJC5kzlBEIZGdbRmSmKebhC8JwrmAieDFNWZtMhoNDEfau5cuvS4k
 mbJ5rVzew9YLlcWFCCA==
X-Authority-Analysis: v=2.4 cv=eZao7LEH c=1 sm=1 tr=0 ts=6b1a0161 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=4h92JMTCafKA-fb_NiOh:22 a=VabnemYjAAAA:8 a=mQ_ENDavXQufIn-axIQA:9
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-ORIG-GUID: r7v0ZyihKinMZBVCRszwARUpi-mjg3w-
X-Proofpoint-GUID: r7v0ZyihKinMZBVCRszwARUpi-mjg3w-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAwNSBTYWx0ZWRfXwFeD/KrrWUlI
 3uaWBXFzvOEU8bC8uWFXDWdDH66B8t/xNXZ7q+LVuNt2pvcsTTyjwp29ToEn8UwfkmwvgTwwISG
 ulco/1Wz5wBkW7M51anGXC4tp6vK21U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

ALG_SET_KEY_BY_KEY_SERIAL looks keys up with Search permission and then
copies their payload into any algorithm with a setkey method. This includ=
es
the hash socket type, although KEYCTL_READ requires Read before exposing =
a
user key. It does not expose the plaintext payload of logon, encrypted, o=
r
trusted keys.

A caller holding only Search can consequently evaluate keyed hashes with =
a
key it cannot read. For a keyed hash with an invertible output, the resul=
t
discloses the key itself.

Use Read permission for the by-serial hash path and accept only user keys=
,
the type whose payload is exposed by KEYCTL_READ. Keep Search permission
for skcipher and AEAD so existing use of logon, encrypted, and trusted
keys for symmetric encryption continues to work.

Fixes: 7984ceb134bf ("crypto: af_alg - Support symmetric encryption via k=
eyring keys")
Signed-off-by: James Burton <jamesburton@meta.com>
---
 crypto/af_alg.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/crypto/af_alg.c b/crypto/af_alg.c
index ab84c4488a15..5bfd6d2b9159 100644
--- a/crypto/af_alg.c
+++ b/crypto/af_alg.c
@@ -328,11 +328,11 @@ static const u8 *key_data_ptr_trusted(const struct =
key *key,
 	return tkp->key;
 }
=20
-static struct key *lookup_key(key_serial_t serial)
+static struct key *lookup_key(key_serial_t serial, enum key_need_perm ne=
ed_perm)
 {
 	key_ref_t key_ref;
=20
-	key_ref =3D lookup_user_key(serial, 0, KEY_NEED_SEARCH);
+	key_ref =3D lookup_user_key(serial, 0, need_perm);
 	if (IS_ERR(key_ref))
 		return ERR_CAST(key_ref);
=20
@@ -348,6 +348,7 @@ static int alg_setkey_by_key_serial(struct alg_sock *=
ask, sockptr_t optval,
 	key_serial_t serial;
 	struct key *key;
 	const u8 *ret;
+	enum key_need_perm need_perm =3D KEY_NEED_SEARCH;
 	int err;
=20
 	if (optlen !=3D sizeof(serial))
@@ -356,14 +357,20 @@ static int alg_setkey_by_key_serial(struct alg_sock=
 *ask, sockptr_t optval,
 	if (copy_from_sockptr(&serial, optval, optlen))
 		return -EFAULT;
=20
-	key =3D lookup_key(serial);
+	if (!strcmp(type->name, "hash"))
+		need_perm =3D KEY_NEED_READ;
+
+	key =3D lookup_key(serial, need_perm);
 	if (IS_ERR(key))
 		return PTR_ERR(key);
=20
 	down_read(&key->sem);
=20
 	ret =3D ERR_PTR(-ENOPROTOOPT);
-	if (!strcmp(key->type->name, "user") ||
+	if (!strcmp(type->name, "hash") &&
+	    strcmp(key->type->name, "user")) {
+		ret =3D ERR_PTR(-EOPNOTSUPP);
+	} else if (!strcmp(key->type->name, "user") ||
 	    !strcmp(key->type->name, "logon")) {
 		ret =3D key_data_ptr_user(key, &key_datalen);
 	} else if (IS_REACHABLE(CONFIG_ENCRYPTED_KEYS) &&

base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
--=20
2.53.1-Meta


