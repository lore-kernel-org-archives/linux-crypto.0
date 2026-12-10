Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918481;
	b=S+vEwrev+LU1p77apCjwfOLWKlP9trn5rN/8MW6N2WFu/su+ai5AVZfoVx+B/6sSigg4
	 v0zcK01RysALKp94qKrQ9wkd9zCca0V0+02GXmSqY6y0jNaJvYMoJCoWT0g/EuIj+sP9n
	 hy+ApFHVbhy2Y13/PTgUr4rHcxFM5MG3wqsOKVPkMBLQPMBXU1iN2qYkpD3t9pztwOm1I
	 0OITKhNW6i17Xv3S8n8NYnzxCSqK1GklCBvWCgLZnixxTgERwJ/vVU1QvHYvJey0q6IrU
	 i5ia9SX/ZW2tBf30UPIHANs/ucVH4fCUnutJ8lSc4Mua9Dn0D5yPBC3VmgULl8qYWwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918481;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version;
	bh=AMqNppJvzoQ7YCcQ9kDvxi0nxhQty+JRvUdLDVHKzkw=;
	b=4YdVEnMUspk4OxZePRo8TJyWCn9xY1XItEk+tHBeHcpSrWtgfqczHltC3YsgROqwT0WH
	 7A/ABfPppnHSS9Fw8M6LBMOcbovKtN2r6njgcz3xPfOW8XmnxnZJAo2hY1ACf8w6X54OS
	 2xSgvJlTX9K8Q/JC1QFy5S3D7a+tOtcraqC6ml6Rgo3T31dN4tmQnK7+UIT9o6179HmmZ
	 VqfHm85yQtvcLV72WOJCR/EDaBKqdh/o1KnJ/64uiwAyfIeAlP30EKN2DXbXuckrWB3Su
	 kchNIppaDydH+HVUP1d67XpUgaXJuDBZc3IOFlmlZ/emYFpSnMBj2FpQx6Oq93qb1fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=P3MbZYPp;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9527606A33E
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 16:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9527606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=P3MbZYPp
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BA470Pw1029019
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 08:01:19 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=AMqNppJvzoQ7YCcQ9kDvxi0nxhQty+JRvUdLD
	VHKzkw=; b=P3MbZYPpWcHq6Q2BmJ8AJrHLz65YorP7YsFyQF34v2N1rnyfM3FKe
	xCckKQTY1Xln1wdnYF/vX0hZG+8wLMmcJHxCP3V3S+VDd9va6mS0GN/ZC4yCmx47
	+3gx78KZQtWhweT1LT3XTbAvT1SnjfzW9SGt7bi8d0GCFu1jOFRdSeHomzMSXKyz
	ZbUXFUxezWvTc4EGRpwZ7OL7T9JftbGzyPiUS5OQOvQD/2fy+kiMcBI2nubHR92M
	H3IX/gmTo/JovlHCWBnJQ5+8VXDQ6841Ty/qd38x9LaAbKxGwEEsTAMCUJlN1NEF
	OPCcv5s3DkOTQiOWgT1FgOHp7l7BrE2fw==
Received: from mail.thefacebook.com ([163.114.134.16])
	by m0001303.ppops.net (PPS) with ESMTPS id 4jfm25kh2n-5
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 08:01:18 -0800 (PST)
Received: from twshared43513.53.prn1.facebook.com (2620:10d:c085:208::7cb7) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 16:01:07 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id B1AF8314EF3C0; Thu, 10 Dec 2026 08:01:06 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: Herbert Xu <herbert@gondor.apana.org.au>, <davem@davemloft.net>
CC: <dhowells@redhat.com>, <jarkko@kernel.org>, <linux-crypto@vger.kernel.org>,
        <keyrings@vger.kernel.org>
Subject: [PATCH v2 1/1] crypto: af_alg: Require Read permission for keys used by hashes
Date: Thu, 10 Dec 2026 08:01:03 -0800
Message-ID: <20261210160103.2981813-2-jamesburton@meta.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261210160103.2981813-1-jamesburton@meta.com>
References: <20261210160103.2981813-1-jamesburton@meta.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfXz64JvQPXiHvd
 M9sRUxvJBusagyvtzVwNcN7CqchX0zsA/JFY/UpjlG0FWb1pO0enIQXUzeq2cmszArfssOoCCMo
 IG6FcMKRG/6kI8wny640lKQ0QXUewD6TT2/DeIczk/vxJhR4pLD0SgIC7bieMpB4ogbriXQFZdE
 1HVbGXFFVCxg8bnp2FWmIdjFPmFHuX9YPSCsN3HUQ8vT9SpWR1Liy2/W5GzwYbm0dovmPUcJJ7i
 TFOrXjt9d8ohIe7rUCOn1yoTllxjm4ACSnpHqqvrk1ovo/z1ZNDBXkOGQ0LvxAZaCWOYhiN8cDd
 C3cpdGv1g6Duqf9+97JNgVA4Aio+TxNufYwHVgQnIt9VkqCnyPCRJF1naZ8/2bB2TNuAllgBk51
 h05y2pg6+8ITIsK4RxwXfldKYhtm4qRECDHcQu867vQUUxXP+ZOFqllXEA3IpRWIxES/U/eD/NC
 VErV5spwSBcISdwllrQ==
X-Proofpoint-ORIG-GUID: YU9UiSpPlMG1PQQNfUfRUQfgk67LP7hF
X-Authority-Analysis: v=2.4 cv=WN3qzXsR c=1 sm=1 tr=0 ts=6b1acccf cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=_78whYxrdx1mplLwxq1U:22 a=VabnemYjAAAA:8 a=WyPiS0VbATRRJQpCyykA:9
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-GUID: YU9UiSpPlMG1PQQNfUfRUQfgk67LP7hF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX3+Cgp2E9DzvI
 XKM34OquzvK9ANQvLDMX7KPrCmj5M3RQH0qi4lT1jgOodUKVHlqq/TkkQc4Ejanc4GG1BQCZJi5
 NhhKTwmoo/7ujqMjsJpO7rLE6FIvh18=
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
Changes since v1:
- Restore -ENOPROTOOPT for unsupported key types on every socket type.
- Update Documentation/crypto/userspace-if.rst with the hash-socket Read =
and
  user-only rule while retaining the skcipher, AEAD, and RNG Search rule.

 Documentation/crypto/userspace-if.rst |  6 +++---
 crypto/af_alg.c                       | 15 ++++++++++++---
 2 files changed, 15 insertions(+), 6 deletions(-)

diff --git a/Documentation/crypto/userspace-if.rst b/Documentation/crypto=
/userspace-if.rst
index d6194346e366..4caccb837962 100644
--- a/Documentation/crypto/userspace-if.rst
+++ b/Documentation/crypto/userspace-if.rst
@@ -432,9 +432,9 @@ mentioned optname:
    data is copied from a keyring key, and uses that data as the
    key for symmetric encryption.
=20
-   The passed in key_serial_t must have the KEY_(POS|USR|GRP|OTH)_SEARCH
-   permission set, otherwise -EPERM is returned. Supports key types: use=
r,
-   logon, encrypted, and trusted.
+   Hash sockets require Read permission and support only user keys. Skci=
pher,
+   AEAD, and RNG sockets require Search permission and support user, log=
on,
+   encrypted, and trusted keys.
=20
 -  ALG_SET_AEAD_AUTHSIZE -- Setting the authentication tag size for
    AEAD ciphers. For a encryption operation, the authentication tag of
diff --git a/crypto/af_alg.c b/crypto/af_alg.c
index ab84c4488a15..f1e94a35c468 100644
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
@@ -356,13 +357,20 @@ static int alg_setkey_by_key_serial(struct alg_sock=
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
+	if (!strcmp(type->name, "hash") &&
+	    strcmp(key->type->name, "user"))
+		goto out;
+
 	if (!strcmp(key->type->name, "user") ||
 	    !strcmp(key->type->name, "logon")) {
 		ret =3D key_data_ptr_user(key, &key_datalen);
@@ -374,6 +382,7 @@ static int alg_setkey_by_key_serial(struct alg_sock *=
ask, sockptr_t optval,
 		ret =3D key_data_ptr_trusted(key, &key_datalen);
 	}
=20
+out:
 	if (IS_ERR(ret)) {
 		up_read(&key->sem);
 		key_put(key);
--=20
2.53.1-Meta


