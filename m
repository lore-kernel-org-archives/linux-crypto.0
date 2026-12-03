Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316480;
	b=q/l6xc7cMrW4YertjONwFUa7jibIAAsIRCD/KUi3ltlol+WI9ujm0jY5VILvGaCvbL7a
	 mxUgT36hU4e57VKpsZKONhqYU2fLQleUMojKnDVgpke4SJRtR6j0GbRGpGjKhJ/j8E1Ns
	 yxbIsjuVYKcqb40AztrwSuRbKx6jS2fRRu4CQrlvi8MPPuQaeIpYNPediEC2L7PPk/Eio
	 RU5+tvSrqb3OZT5Z3cxD1k8ak2dYlwyoS3awGLTutl8yN2EfoLiBAA/O66JL7JGywkCI6
	 KEvAhw1fUoE0eAVjk4P/baRHtuDVPfSxrAv1zN7gOJQ6jprrZk1AXZQmivbUC/pVfyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316480;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QSmxQtzwolZzncFMlPQ9aY7oTEkCshL47u9J/JGf99k=;
	b=5gDZDtvXjCyyjBSccZPcUVLvlZNIUOITAOFFnLlEeLHRJqMtEkLrcZ2BRPKgbHh4N/0Q
	 h4I+sNolbSgei2MPUGNgt7eOoBfrpMNONSpOvyFsoMwxLpgzwg/6KB8q5vyZTP6KbpVoB
	 ZLabhY78dCSBYCnOAgsgVFZLkRCmRgfMbBvIwn+qaSAln3lfg+q0vez4BoAYmHsIWAe8I
	 2clj7HmluTeLQzl6rMPDEXo8iFYJUpfvIMdlCD8Ctjfh26+u5KG2e88h+vuzP7Dh5I0xy
	 sr0ekPfHK93lXV03BuglJMWkWK5vOGwNv9eGztkRGON7+pI+8EQ99kBoBTzOQeIZMfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WsiDyu5m;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D7C8606A322;
	Thu,  3 Dec 2026 16:48:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D7C8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WsiDyu5m
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3G4WQj3847842;
	Thu, 3 Dec 2026 16:47:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=QSmxQt
	zwolZzncFMlPQ9aY7oTEkCshL47u9J/JGf99k=; b=WsiDyu5m/NRiYdQQofgJ68
	JAZo4BlJP+3XzTYOVIuSqYFNqaQkHrwIGmAvFxN3+EtL73nuyweVqUdL+dMUzB2Q
	nwFjZma42gCz7c3iTswsjOlM3ORSWotnP/RV+o6BVJctFELypdszVHT8UD19fRc2
	aNpofMCl4VyPc1jpr8uunpi0bRzo4zQvEvcSyuuHUkVXTv441pzP/Dyc7YsarNDz
	xMALCbrxwLmWeOcigH3gmjIYeMvRuqU1bwdCUlzPsqV16RZVctwK5/nGrN2DXQra
	NOIk9No4QprXxSUrsMFN/QIET1H2Ce+ThEXQZ8sKL5696ltRUziG1TRYJwkuxqYA
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp68055-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 16:47:51 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Fp1nQ771494;
	Thu, 3 Dec 2026 16:47:50 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb7h992vc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 16:47:50 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3GloZl10420778
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 16:47:50 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8539658056;
	Thu,  3 Dec 2026 16:47:50 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EC82D58065;
	Thu,  3 Dec 2026 16:47:49 +0000 (GMT)
Received: from [9.47.158.153] (unknown [9.47.158.153])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 16:47:49 +0000 (GMT)
Message-ID: <3bd39cbf-7c3f-47c5-9e3e-27cfd24ae33b@linux.ibm.com>
Date: Thu, 3 Dec 2026 11:47:49 -0500
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] crypto: ecc - Keep the random initial Z below
 2^521 on P-521
To: aiyengar1990@gmail.com, Lukas Wunner <lukas@wunner.de>,
        Ignat Korchagin <ignat@linux.win>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Jarkko Sakkinen <jarkko@kernel.org>
Cc: linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org,
        Erwin Pawliczek <pawliczekerwin@gmail.com>,
        Laveesh Bansal <laveeshb@laveeshbansal.com>
References: <20261128-ecc-p521-small-scalars-v2-0-0648f492bca4@gmail.com>
 <20261128-ecc-p521-small-scalars-v2-1-0648f492bca4@gmail.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20261128-ecc-p521-small-scalars-v2-1-0648f492bca4@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: tdGmQlvFGDAebyCw3pf4OG837n15I5Vb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NiBTYWx0ZWRfXzLJEWPz5DgZn
 DlE6EdcL4e6I0e3rjxNwkOJV6Eqg3LiHESwZpZ10aIifm0nK7Fpyk0baPWR6mXsnR5k/qjL1cH0
 UCGTAQMJpVetAOtK65A5+b7L5WQ5DUY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NiBTYWx0ZWRfX2QRfRKVy3fdW
 EpXY9MlVNSz8EJiAZSH08mKYBuZ2GQ6u9qNwGD+wPZ7TXMNS5qj3qtJbqiant5RyRWmqAS3+94r
 AjxJ/pRpOZC5ZRiC0kC7Hm3t2v4OkBnEOD6QT7dzWat3QPRbrM6k6BxI57bvCYWAJ1K7+VttYgF
 uiU5xU5s5cCro/w+lzYRf1dv7HtZEtVoAjSw24WqIg1hqcsJdPLF8cjnvMXgy8IkX4Bv7hk1vj6
 DwrFMx3usv2SvmgrRlYoOyWsX1HNFF8ABhZV21S+h1sM73uGqK84Q4PgloAlNnsmbBmvK3KNnWp
 pqr8T8A4mHx8KRsWPZJA09ZbwL8tshpRFzwlxxCk/rAAocPot1ufl1kPrd8hrOWIsWw5neRx8t0
 E572atRBzdihzuEWarqo05SuS0pYhowHQDvpYbwXNX0iu6v7ypU892LswgLwQ+VfTpX25GnaAs8
 oXGaXwgTx4fgi9VF55A==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b119d38 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=pGLkceISAAAA:8
 a=QfggKeMjAAAA:8 a=VnNF1IyMAAAA:8 a=05Uyq8c77LLmdY_ON-wA:9 a=QEXdDO2ut3YA:10
 a=KawSF8pKvnAe-OBSxQn-:22
X-Proofpoint-ORIG-GUID: j2JC0uGHA2lZjZUVCmDl_CZfVvViyKh-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030066



On 11/28/26 12:38 PM, Arun Iyengar via B4 Relay wrote:
> From: Arun Iyengar <aiyengar1990@gmail.com>
> 
> Erwin Pawliczek's commit cd65eaf17841 ("crypto: ecc - Randomize the
> initial Z in ecc_make_pub_key()") takes the initial Z from ndigits * 8
> random bytes, as crypto_ecdh_shared_secret() already did. On P-521 that
> is a 576-bit number, but vli_mmod_fast_521() only reduces products of
> numbers below 2^521. With a 576-bit Z, every P-521 ecc_make_pub_key()
> call returns -EAGAIN. There is no in-tree P-521 caller yet.
> 
> Get Z from one helper at both sites that keeps the random bits to the
> curve's bit length. The other curves are unchanged.
> 
> Tested in UML: P-521 ecc_make_pub_key() now matches a Python reference
> for the tested keys from 2^522 - 2n up to n - 3. Smaller keys are fixed
> by the next patch. The ecdsa-nist-p521 self-tests still pass.
> 
> Fixes: cd65eaf17841 ("crypto: ecc - Randomize the initial Z in ecc_make_pub_key()")
> Cc: Erwin Pawliczek <pawliczekerwin@gmail.com>
> Tested-by: Laveesh Bansal <laveeshb@laveeshbansal.com>
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>

Reviewed-by: Stefan Berger <stefanb@linux.ibm.com>

> ---
>   crypto/ecc.c | 20 ++++++++++++--------
>   1 file changed, 12 insertions(+), 8 deletions(-)
> 
> diff --git a/crypto/ecc.c b/crypto/ecc.c
> index 6696bf0d90a6..a56a33e4eccb 100644
> --- a/crypto/ecc.c
> +++ b/crypto/ecc.c
> @@ -1609,13 +1609,22 @@ int ecc_gen_privkey(unsigned int curve_id, unsigned int ndigits,
>   }
>   EXPORT_SYMBOL(ecc_gen_privkey);
>   
> +/* Random initial Z for ecc_point_mult(), below 2^nbits */
> +static void ecc_rand_z(const struct ecc_curve *curve, u64 *z,
> +		       unsigned int ndigits)
> +{
> +	get_random_bytes(z, ndigits << ECC_DIGITS_TO_BYTES_SHIFT);
> +	/* P-521: the fast reduction only takes products of 521-bit numbers */
> +	if (curve->nbits % 64)
> +		z[ndigits - 1] &= GENMASK_ULL(curve->nbits % 64 - 1, 0);
> +}
> +
>   int ecc_make_pub_key(unsigned int curve_id, unsigned int ndigits,
>   		     const u64 *private_key, u64 *public_key)
>   {
>   	int ret = 0;
>   	struct ecc_point *pk;
>   	u64 rand_z[ECC_MAX_DIGITS];
> -	unsigned int nbytes;
>   	const struct ecc_curve *curve = ecc_get_curve(curve_id);
>   
>   	if (!private_key || ndigits > ARRAY_SIZE(rand_z)) {
> @@ -1623,9 +1632,7 @@ int ecc_make_pub_key(unsigned int curve_id, unsigned int ndigits,
>   		goto out;
>   	}
>   
> -	nbytes = ndigits << ECC_DIGITS_TO_BYTES_SHIFT;
> -
> -	get_random_bytes(rand_z, nbytes);
> +	ecc_rand_z(curve, rand_z, ndigits);
>   
>   	pk = ecc_alloc_point(ndigits);
>   	if (!pk) {
> @@ -1719,7 +1726,6 @@ int crypto_ecdh_shared_secret(unsigned int curve_id, unsigned int ndigits,
>   	int ret = 0;
>   	struct ecc_point *product, *pk;
>   	u64 rand_z[ECC_MAX_DIGITS];
> -	unsigned int nbytes;
>   	const struct ecc_curve *curve = ecc_get_curve(curve_id);
>   
>   	if (!private_key || !public_key || ndigits > ARRAY_SIZE(rand_z)) {
> @@ -1727,9 +1733,7 @@ int crypto_ecdh_shared_secret(unsigned int curve_id, unsigned int ndigits,
>   		goto out;
>   	}
>   
> -	nbytes = ndigits << ECC_DIGITS_TO_BYTES_SHIFT;
> -
> -	get_random_bytes(rand_z, nbytes);
> +	ecc_rand_z(curve, rand_z, ndigits);
>   
>   	pk = ecc_alloc_point(ndigits);
>   	if (!pk) {
> 

