Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655760;
	b=OeU+FPJh3GQVc9TX97S32qSOokKC4+vK13p3bxB6IjIha+QAgsiXLTpfK7VVbg3X4hyS
	 l0beVM3qTsrw+1lB7NiNiXU6V7z0SW2DPz0jiDXjRxtl21/ZHHz0pt4bcTy4FEk7Mxa6Z
	 z8gtvHAWqHSAI+AcMUTFW3rzYWtsvjNOIPNiYGGlRN1+IW8hkENGTPoqtFB+Ihb97myyb
	 yUJ4EMqp7T5oo3gujZqlZIl3kqPbtxPf0YfidENAxzk4AxkLeUIk3ZxfrjjR0x63uuQTx
	 tmlThCahjWoG/VqMKQqZakUv73K7iwJaXPbtxZB6cFRVjH+GeBAQ/AZDcH04ljogPOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655760;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Pq6h0ER7UMX4U+pjXVzpOtRfPF/z0MEbF+TN+DU5LHw=;
	b=XyBfAKZ3sesSeE04gngr6aMffOhQGb3gpcU1sWd/t5NX8DnTsOB9aXfiLG+0TC8NP1C0
	 c/JTRbQj/WOZ7sHqF5e6CX+tuZKupU1W0QBB/glQN7QFtPPQ3/E+4RtLb3M1XNIrb4OFU
	 8NRTnSrfrxyOM6DuPX/fWE4B3itgwAhKvuS/oETGVHYxBx0tiDRk5btnIPNMI7KAumVJM
	 OwYY9HBlUlU2P59GhKLSkIGzZcdz9jq0FvM60QJODm4CedKfIrNqM1Eobfk0Z28E3qH89
	 i6Oq/ZkpJvKjpo6v4e2AJ6tLn3EYIzdZ+sQe2lHrLI9rh11DJ72lNRq6lR5xaCPcL4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ptMX1qQn;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDBC3606A69B;
	Mon,  7 Dec 2026 15:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDBC3606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ptMX1qQn
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUBhs2048817;
	Mon, 7 Dec 2026 15:02:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=Pq6h0E
	R7UMX4U+pjXVzpOtRfPF/z0MEbF+TN+DU5LHw=; b=ptMX1qQnaG8F+0sCu4lcMz
	Ef5H/VIoo0C2nTKSV8EJp9V7iptaWiwYn7v4KZrmRl0rQUhvt5sa8g6r1NtNR9Yj
	RCNZuGXJ+a1akdhoCFEdbjxzGmdiwsBu2twbzVPPdz1tBOUnlSeaAE91JfN6iDxR
	vgtaFuMzcaAWWUNEmeD38wyTtHJavFtifC1f6JJmywp10+8wcdIWX4hoNEmEiMw/
	gkcwR+cFpdR+0PFhdTmxoIQhcmGvYXlxg/vY+XJyWwZdzlejdYbldnisyfffiD62
	cqgal0xb9Hf/zEJrwq4zJHkoBMShEzylw7gVVeqzyz2o2ppnjtoJPSQX+WJP5Ahw
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca431gk6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:02:23 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7EJXOi1641648;
	Mon, 7 Dec 2026 15:02:22 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavntg7-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:02:22 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com [10.241.53.105])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7F2LQg13042262
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:02:21 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id ABF4858055;
	Mon,  7 Dec 2026 15:02:21 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0337358043;
	Mon,  7 Dec 2026 15:02:21 +0000 (GMT)
Received: from li-43857255-d5e6-4659-90f1-fc5cee4750ad.ibm.com (unknown [9.61.161.253])
	by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 15:02:20 +0000 (GMT)
Message-ID: <109e508c5f422be4bcfe976b305ba8bb04ce081c.camel@linux.ibm.com>
Subject: Re: [RFC PATCH 2/8] pkcs7: return the content digest from
 pkcs7_get_digest()
From: Mimi Zohar <zohar@linux.ibm.com>
To: Bruno Meneguele <bmeneg@redhat.com>, linux-integrity@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, keyrings@vger.kernel.org,
        roberto.sassu@huawei.com, dhowells@redhat.com,
        Eric Biggers
 <ebiggers@kernel.org>, bauerman@linux.ibm.com,
        stable@vger.kernel.org, linux-crypto@vger.kernel.org
In-Reply-To: <20261127025912.1383750-3-bmeneg@redhat.com>
References: <20261127025912.1383750-1-bmeneg@redhat.com>
	 <20261127025912.1383750-3-bmeneg@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 10:02:20 -0500
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfXwi/z+kKP0Fm4
 Ewwm+pZm3+KKv3aiK+W34HrGp7dmYed/m6D1/Bg5ks6QSqKw9HAQmmJD+ntyk8WT+TOuGlTHx0d
 gFNqPFVfFIkqMmyw9PswajgnrMQ/0WMennLat9BkPpzNVqBgbBfCbelGFA75J2nMPWqs6E0mFbf
 QjHJ21uWvwz4ZkqJK2+hSpKGaLYDCkrO2m9gh6az94Lqr2tcvVlXuQT3Y4Nf1GJa0vvAJSbw8sv
 Z3Xam1XUa5ANYoSJ8fhe2345tSRYdv/GMqJhGyps7Uw+P0fs28h6WtQuWYCwkTv67GitHIsj6xn
 GUTcCTwU+i/yoS63QLbWUX5ZmrUpm6JDBF69Zvyfg1TI+pbiaYW/QL89UR2M+rhGXtPKyQHLZ9t
 x7omPOBud3/wz/1Lte65gOzNmKp59bPpBWGN4P9uZ9JvySjew4BX1ixlbl0r+UzuQ4Us98H56wJ
 0YGlsSfxs7+NR7+wIKA==
X-Proofpoint-GUID: e64Kxe8BFftayoRN9R1C_jjgTgZGXpR0
X-Proofpoint-ORIG-GUID: e64Kxe8BFftayoRN9R1C_jjgTgZGXpR0
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b16ca7f cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=20KFwNOVAAAA:8 a=3Vp-HkHYLZsQkLH_qMIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX10YKB8omdknK
 FEN5SqPHy58zqCNdUxP7WM7Z6VJUOkKodiGLC8yZO41/J+4N241um4l1WoKYIG5zbYN+9sG8K+E
 ZBPiYC9pRe0beo7rjCYqS2Ks6ANydVw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1011 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070049

[Cc: Eric Biggers, linux-crypto@vger.kernel.org]

On Thu, 2026-11-26 at 23:59 -0300, Bruno Meneguele wrote:
> When generating an appended module signature with authenticated attribute=
s,
> allowed only for ML-DSA with OpenSSL v3.x, pkcs7_digest() stores the file
> content digest in sig->m and then check it against the messageDigest
> attribute, later on it overwrites sig->m with a copy of the whole
> attributes set, setting sig->m_size to its length and returning it to the
> caller.
>=20
> As consequence, a caller like IMA always fails on its binary blacklist
> check because it's, possibly, comparing a file digest (blacklisted digest=
)
> against the authenticated attributes data (computed and stored at sig->m)=
.
> On such case, return the messageDigest attribute instead.
>=20
> Fixes: f3eccecd782d ("pkcs7: Allow the signing algo to do whatever digest=
ion it wants itself")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bruno Meneguele <bmeneg@redhat.com>

Thanks, Bruno.  This is the right fix.  It parallels IMA sigv3, where the
signature covers a structure containing the hash algorithm and the file dat=
a
hash, and IMA includes that hash in the measurement list.  Here the signatu=
re
covers the authenticated attributes, and messageDigest, with sig->hash_algo=
, is
the file data hash.  It belongs in the d-modsig template field, not only in=
 the
blacklist check.  More on that in 5/8.

Nits: "check" -> "checks", "As consequence" -> "As a consequence".  Also, s=
ign-
file only generates authenticated attributes for ML-DSA with OpenSSL < 4, b=
ut
pkcs7_digest()'s handling of them isn't ML-DSA specific, so a short wording
change would avoid confusion.

This leaves pure ML-DSA, without authenticated attributes.  The signature i=
s
over the file data itself, so the PKCS#7 message contains no file data hash=
, and
the parser sets hash_algo to "none".  As a result pkcs7_get_digest() has no
digest to return, which IMA needs for both the blacklist check and the d-mo=
dsig
template field.

> ---
>  crypto/asymmetric_keys/pkcs7_verify.c | 15 +++++++++++----
>  1 file changed, 11 insertions(+), 4 deletions(-)
>=20
> diff --git a/crypto/asymmetric_keys/pkcs7_verify.c b/crypto/asymmetric_ke=
ys/pkcs7_verify.c
> index 356570b6d6aa..db3f6d080ccf 100644
> --- a/crypto/asymmetric_keys/pkcs7_verify.c
> +++ b/crypto/asymmetric_keys/pkcs7_verify.c
> @@ -155,15 +155,22 @@ int pkcs7_get_digest(struct pkcs7_message *pkcs7, c=
onst u8 **buf, u32 *len,
>  =09ret =3D pkcs7_digest(pkcs7, sinfo);
>  =09if (ret)
>  =09=09return ret;
> -=09if (!sinfo->sig->m_free) {
> +
> +=09/* 'm' holds the digest or a copy of authattr, if the algorithm signs
> +=09 * the data directly.
> +=09 */

This comment is confusing.  When there are authenticated attributes, sig->m=
 no
longer holds the file data hash, but the signed attributes. The file data h=
ash
is the messageDigest attribute, which is why it's returned directly.

Please update the comment.

> +=09if (sinfo->authattrs) {
> +=09=09*buf =3D sinfo->msgdigest;
> +=09=09*len =3D sinfo->msgdigest_len;
> +=09} else if (sinfo->sig->m_free) {
> +=09=09*buf =3D sinfo->sig->m;
> +=09=09*len =3D sinfo->sig->m_size;
> +=09} else {
>  =09=09pr_notice_once("%s: No digest available\n", __func__);
>  =09=09return -EINVAL; /* TODO: MLDSA doesn't necessarily calculate an
>  =09=09=09=09 * intermediate digest. */

Eric, David: could you explain what this TODO is intended to address?

>  =09}
> =20
> -=09*buf =3D sinfo->sig->m;
> -=09*len =3D sinfo->sig->m_size;
> -
>  =09i =3D match_string(hash_algo_name, HASH_ALGO__LAST,
>  =09=09=09 sinfo->sig->hash_algo);
>  =09if (i >=3D 0)

thanks,

Mimi
