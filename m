Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316989;
	b=R+0y6ctXEqzielTm44kuAI8Arj307+e4wSgOlnB1R/aLFA1GTrhm7wCx8X8c6K0nnavO
	 Eeju8wd4Ay5zJQ2HVzZg8GexN58MvGuuApV3McT57B8nDqEt0r0c1yRwst1n9jQo1fvc/
	 PzIzAn4Zoztv89ZX9RxFRcYHpC3qzNR3BP7y5PoSpOStpbpx1/FJAlVwEXnlgfAKjj1wu
	 yOyxO9zQm4celv0tOalc0rh1liMIrKGR/dMSIGZELr7iUhDz5EPXXFuM1BSIChC2gIQ2/
	 K3/6ZYZElnOIGmX4YECP4yLTdDcBOVxq4PbLa+VEZrxo8K/59SfsF+yzS0Rh76nUVgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316989;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4A9Te+NFtStjvjXoTDfRU15qESqe9JqVFmZAeGR34CI=;
	b=X1AEMoW+X/NJLrGXRFpBOzWhQMl7px9d9+Z6oEmCR4JOxLAe+P8IdtRJZmI+Dsj1A4vL
	 QMTKxRqMYGQBGwihWW1ikUf/wEdVEGE3aVgPuwg7vTVNJ0CuhjrrXfX8tXwqzdGB4FLlp
	 NDiZ4SCuNrSyRVdWQoT9KVTjljDbelnihvdIi3Rwg7fC1Pq+bYYxg0h5QY/tm3ZetzQfn
	 QqlXul+AF/4oZVzexkdz1N2yTlrYlcUf0cpj6CZ7GzZy9y3+DwmsKegM2IsQayjEkL9Mq
	 V5LHdpAZQCCzIwsa5axDVkd8YnKioks+a0SEt/CvyC5XBkd33vkfJWPuoU2GyBjgsIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=EBjpSX1X;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E63606A322;
	Thu,  3 Dec 2026 16:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15E63606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=EBjpSX1X
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3G4Y013981936;
	Thu, 3 Dec 2026 16:56:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=4A9Te+
	NFtStjvjXoTDfRU15qESqe9JqVFmZAeGR34CI=; b=EBjpSX1XQWgh17XDGB8XoS
	j2eDU66wzsP3re6nMy4QGRp+Fv73IvBUjp4IYPPc/SWbf8a2HKM0VqAPjUf3oTyV
	1qf6GcoEhtORuOq4PmbkBf7thARoXrrU5JBUzX74Zz3iJpw9fkKJEREooGrXhY3z
	L99aEp5PEKHieL1B+X6xgWvjQyCVMVbSbZMga9LcPihPD3v7yxMWtjAB9fWEKEt6
	BERwYHGgKJEmGrI+k0EhMUqKtKptDPuXBnAL+v6IQIYazAWzojJzArlETwBe9z/w
	9h1JRt8YaPnTLDn4pX2YrMZyQ+55nG4hda+2UA1OUt6i57jHmzah8mCjcTncWhDg
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf4832h-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 16:56:04 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Fp6TL017126;
	Thu, 3 Dec 2026 16:56:03 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jaajsf2y5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 16:56:03 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3Gu2AD6947410
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 16:56:03 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B0A645806D;
	Thu,  3 Dec 2026 16:56:01 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D9C2A5805A;
	Thu,  3 Dec 2026 16:56:00 +0000 (GMT)
Received: from [9.47.158.153] (unknown [9.47.158.153])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 16:56:00 +0000 (GMT)
Message-ID: <274ba94b-dc15-4c52-b856-e39fb442bcb9@linux.ibm.com>
Date: Thu, 3 Dec 2026 11:56:00 -0500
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
Subject: Re: [PATCH v2 3/3] crypto: ecc - Add KUnit test for P-521 public key
 generation
To: aiyengar1990@gmail.com, Lukas Wunner <lukas@wunner.de>,
        Ignat Korchagin <ignat@linux.win>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Jarkko Sakkinen <jarkko@kernel.org>
Cc: linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org,
        Erwin Pawliczek <pawliczekerwin@gmail.com>,
        Laveesh Bansal <laveeshb@laveeshbansal.com>
References: <20261128-ecc-p521-small-scalars-v2-0-0648f492bca4@gmail.com>
 <20261128-ecc-p521-small-scalars-v2-3-0648f492bca4@gmail.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20261128-ecc-p521-small-scalars-v2-3-0648f492bca4@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NiBTYWx0ZWRfX4O1HWnvkv2ab
 swDpuoVfzDNDh+NYsJxGD4w0Oa1rkEkrtPTACSPZ8DmDxN9vefZK4FinLsNRby+QXSxkCTy85xE
 +nxwfJMHk0Vb+MtdW3CNsBVBwX9VmWQ=
X-Proofpoint-ORIG-GUID: -TO8crXvu2oufIssn-wRyoM-SSDBmcNc
X-Proofpoint-GUID: rHdKXNsCaKlR1ChkfVXMFMqnZ5TRigjS
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b119f24 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=mDV3o1hIAAAA:8
 a=pGLkceISAAAA:8 a=QfggKeMjAAAA:8 a=VnNF1IyMAAAA:8 a=Z5gtDNg7sHtr8OCKJC0A:9
 a=QEXdDO2ut3YA:10 a=KawSF8pKvnAe-OBSxQn-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NiBTYWx0ZWRfX1DdCifsb4DwT
 yz+rz70MFj928H+kk98+QQQGZfrqurMpa71xDKd1/cuhEr7cGAipmqMS3u1OghgF9gRNP892mrB
 y7B3lVQxTJV7pVa9uQgAyi9ZbHUt9JBduKAh3MRe6AxCCKaKkmT8hpQOqYiQVGOsVwV72lhV2LC
 LXJNcpzogZ/2vDGopOV4HeAdYUokF0ev+qHZkAJIchWUfm49u5biWBg/Fmj7j6ei6oHV3GCwZDg
 pROUVGuD664qvyXKtUNuXkonlX4xVijGMUa1fHxUnvn21jYqQ+LH40qXewhecNzgF/XTDQmda5r
 MG4PNWFo+2RRJvKs5s7c3Dn2e6wmuWXi1WVRpw5rzhuNdRgyvWh8vUKzERgJrJu0rk7m3O/tbqw
 yQ4cSMULDt3+Q08+e4vb4g5g02hhVg9jaIYbt9Aw0PAaeiWfN8F31hnp7TCdW7Qp7mW7PS8HVXg
 jgt1yuyoxYJZ7tpO5aw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030066



On 11/28/26 12:38 PM, Arun Iyengar via B4 Relay wrote:
> From: Arun Iyengar <aiyengar1990@gmail.com>
> 
> Nothing tests ecc_make_pub_key() on P-521. Add a KUnit test that
> compares the public keys for k = 2, 2^259 and n - 3 with known values.
> It fails without the previous two patches.
> 
> Suggested-by: Laveesh Bansal <laveeshb@laveeshbansal.com>
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>

Tested-by: Stefan Berger <stefanb@linux.ibm.com>
> ---
>   crypto/Kconfig    | 11 +++++++
>   crypto/Makefile   |  1 +
>   crypto/ecc_test.c | 94 +++++++++++++++++++++++++++++++++++++++++++++++++++++++
>   3 files changed, 106 insertions(+)
> 
> diff --git a/crypto/Kconfig b/crypto/Kconfig
> index 6682ac091b38..a4c8632ef4f4 100644
> --- a/crypto/Kconfig
> +++ b/crypto/Kconfig
> @@ -296,6 +296,17 @@ config CRYPTO_DH_RFC7919_GROUPS
>   config CRYPTO_ECC
>   	tristate
>   
> +config CRYPTO_ECC_KUNIT_TEST
> +	tristate "KUnit tests for ECC public key generation" if !KUNIT_ALL_TESTS
> +	depends on KUNIT && CRYPTO_ECC
> +	default KUNIT_ALL_TESTS
> +	help
> +	  Enable KUnit tests for ecc_make_pub_key().  The tests generate
> +	  NIST P-521 public keys for small, mid-sized and large private
> +	  keys and compare them with known values.
> +
> +	  If unsure, say N.
> +
>   config CRYPTO_ECDH
>   	tristate "ECDH (Elliptic Curve Diffie-Hellman)"
>   	select CRYPTO_ECC
> diff --git a/crypto/Makefile b/crypto/Makefile
> index 42a4a0d5a466..32a3d3e7fd8e 100644
> --- a/crypto/Makefile
> +++ b/crypto/Makefile
> @@ -167,6 +167,7 @@ obj-$(CONFIG_CRYPTO_USER_API_RNG) += algif_rng.o
>   obj-$(CONFIG_CRYPTO_USER_API_AEAD) += algif_aead.o
>   obj-$(CONFIG_CRYPTO_ZSTD) += zstd.o
>   obj-$(CONFIG_CRYPTO_ECC) += ecc.o
> +obj-$(CONFIG_CRYPTO_ECC_KUNIT_TEST) += ecc_test.o
>   obj-$(CONFIG_CRYPTO_ESSIV) += essiv.o
>   
>   # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=124949
> diff --git a/crypto/ecc_test.c b/crypto/ecc_test.c
> new file mode 100644
> index 000000000000..cf6522b7eea4
> --- /dev/null
> +++ b/crypto/ecc_test.c
> @@ -0,0 +1,94 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * KUnit tests for ecc_make_pub_key() on NIST P-521.
> + *
> + * The expected points were computed with a Python reference and checked
> + * against OpenSSL.
> + */
> +#include <kunit/test.h>
> +#include <linux/module.h>
> +#include <crypto/ecdh.h>
> +#include <crypto/internal/ecc.h>
> +
> +#define P521_DIGITS	ECC_CURVE_NIST_P521_DIGITS
> +
> +struct ecc_p521_vec {
> +	const char *desc;
> +	u64 k[P521_DIGITS];
> +	u64 x[P521_DIGITS];
> +	u64 y[P521_DIGITS];
> +};
> +
> +static const struct ecc_p521_vec ecc_p521_vecs[] = {
> +	{
> +		.desc = "k = 2",
> +		.k = { 2 },
> +		.x = { 0xf43e3933ba6d783dull, 0xcf2fa364d60fd967ull,
> +			0xaa104a3a35c5af41ull, 0xb3b204da6ef55507ull,
> +			0x2c6e5505d769be97ull, 0x7403279b1ccc0635ull,
> +			0x2fcb288148c28274ull, 0x3c219024277e7e68ull, 0x43ull },
> +		.y = { 0x1be356d661f41b02ull, 0xeafcbe95edc0f4f7ull,
> +			0x93937fa99a3248f4ull, 0xb3e377de9f251f6bull,
> +			0xab21a29906c42dbbull, 0xc6b5107c4da97740ull,
> +			0xa7f3eceeeed3f0b5ull, 0xbb8cc7f86db26700ull, 0xf4ull },
> +	},
> +	{
> +		.desc = "k = 2^259",
> +		.k = { [4] = 0x8ull },
> +		.x = { 0xdfbfa8c0b9f59031ull, 0x683df70ba5e17023ull,
> +			0x07958fdc42ce28b7ull, 0xb8965b5bc6d4dc78ull,
> +			0x78441b9a6e4b4290ull, 0x3909e659ea4b4aa1ull,
> +			0x9c8f59c629b6cd62ull, 0xf400a01919a026ccull, 0xcfull },
> +		.y = { 0x09844edef77fa34full, 0x9da8cdc495b4acfaull,
> +			0x5bb762074d52835bull, 0xc39505e29c0584e1ull,
> +			0x4c9a0f296c4f318eull, 0xdd1a8f417d87f206ull,
> +			0x423805cd95ec312cull, 0x21639f519304343eull, 0x92ull },
> +	},
> +	{
> +		.desc = "k = n - 3",
> +		.k = { 0xbb6fb71e91386406ull, 0x3bb5c9b8899c47aeull,
> +			0x7fcc0148f709a5d0ull, 0x51868783bf2f966bull,
> +			0xfffffffffffffffaull, 0xffffffffffffffffull,
> +			0xffffffffffffffffull, 0xffffffffffffffffull,
> +			0x1ffull },
> +		.x = { 0xa5919d2ede37ad7dull, 0xaeb490862c32ea05ull,
> +			0x1da6bd16b59fe21bull, 0xad3f164a3a483205ull,
> +			0xe5ad7a112d7a8dd1ull, 0xb52a6e5b123d9ab9ull,
> +			0xd91d6a64b5959479ull, 0x3d352443de29195dull,
> +			0x1a7ull },
> +		.y = { 0xa0a7735e11793f1aull, 0x0efa36436c5a6fbdull,
> +			0xd2a5312e213c38f3ull, 0xd1d22b30723a8a4full,
> +			0x2d0754e05caa3113ull, 0x0eaa8057d562fce8ull,
> +			0x686079393547eb0dull, 0x64fc4682059d2226ull, 0xc1ull },
> +	},
> +};
> +
> +KUNIT_ARRAY_PARAM_DESC(ecc_p521, ecc_p521_vecs, desc);
> +
> +static void ecc_p521_make_pub_key(struct kunit *test)
> +{
> +	const struct ecc_p521_vec *v = test->param_value;
> +	u64 pub[2 * P521_DIGITS], x[P521_DIGITS], y[P521_DIGITS];
> +
> +	KUNIT_ASSERT_EQ(test, ecc_make_pub_key(ECC_CURVE_NIST_P521, P521_DIGITS,
> +					       v->k, pub), 0);
> +	ecc_swap_digits(pub, x, P521_DIGITS);
> +	ecc_swap_digits(&pub[P521_DIGITS], y, P521_DIGITS);
> +	KUNIT_EXPECT_MEMEQ(test, x, v->x, sizeof(x));
> +	KUNIT_EXPECT_MEMEQ(test, y, v->y, sizeof(y));
> +}
> +
> +static struct kunit_case ecc_test_cases[] = {
> +	KUNIT_CASE_PARAM(ecc_p521_make_pub_key, ecc_p521_gen_params),
> +	{}
> +};
> +
> +static struct kunit_suite ecc_test_suite = {
> +	.name = "ecc",
> +	.test_cases = ecc_test_cases,
> +};
> +
> +kunit_test_suite(ecc_test_suite);
> +
> +MODULE_LICENSE("GPL");
> +MODULE_DESCRIPTION("KUnit tests for ECC public key generation");
> 

