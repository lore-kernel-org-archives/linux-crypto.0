Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316770;
	b=VBzxDF5uHwWYVCWhdyJSmWXMJY4nAXek0CBwu/G9HWEEFrGeg32q+GX3RJ6toageDuxl
	 W+QhJ3FuZbh4mZzvhU0tx79JgN212XC+Vg+janbRvuxPiQQgLP+Gd6dVtEUYmyOBojkAK
	 p/S01wrVtMyI2G0w87xd/Knz2ijeQvhod2vBPcN/RkD5jzd4k0unysuqg1STxXrb9vZUm
	 oZrkuDgxJDPE9KXZIttTyfrT+e7Lw7gmvYEnnVEP0vbBd98RFY/aLIWoYFdXdhM8EQ3QL
	 eVtTGOqZuvo7+6TP+gnzuuoFxgVaxU/IZ5K0VWMakMndQfQmAgtH3qYsD0ZE3aH3wGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XuiiuDC79AKIP60z42LhJv6yPBz1ZPSOmEIdrwSUKQY=;
	b=Lq42+PqVbGZxFZOwrz0NqRnZW0Nw6gKP7T6Nn8pMimA7xfg027eJjM3/cTt6q8G8JbQ/
	 fqjUnNGbZQdgQEqNwc8Go1388G6ZF4FngKikI4B1OxSaVNC17r3WR/aD1+iJZvcJcmVAr
	 JFmdv1RkIYf72qQN/TM4KNROnRyUfKxFfBt8/qCYVJwKLejbo7jNKU2OHVDE73YuEIFrW
	 uOGxqPi5VQbA+fxOq3qwp4sPoPaVG41yq8SEu+vtT7IeEZ0TYiFRZhy71N0MB84sQRhHj
	 iV07yb4aMKrYeKY+AfHzy5++Ki10gEq7RfsScPP5Vqchn6RJxqVNOFzNlTVEscvJ2Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=J+beDE66;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA063606A32D;
	Thu,  3 Dec 2026 16:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA063606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=J+beDE66
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3G4fN73816035;
	Thu, 3 Dec 2026 16:52:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=XuiiuD
	C79AKIP60z42LhJv6yPBz1ZPSOmEIdrwSUKQY=; b=J+beDE66fC+cIvx+6ww8t6
	mhY+MF1lPqUYOOveZbZPpukLQ3MEiuHjqzm8PdpBbuRVGVzI+3yqy+6d21o1efc7
	nA7fS3x6SbE8NpSBme7u1hkKHQ7g642Z5zFafMs8WIOk23THD5ai4RCZelERxLlV
	IIR+iacyiLVq/HRtGykPcCJYXxD7P9BqQ9uP6UNOd7ummuwviMfTsinHsttAyQnI
	ZqJfoJ4ARsdWBDlk1PvERLJCDqGMqCz8Wlhanopci1R9vmT7QVmc8tU7sWM69fxI
	/Ebck9F41/rD9b5gM4MxJ+nbxacIumflO0+d2z+KW+JVe/7e1YzyVGrbPkt3cT/g
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jan7uwyny-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 16:52:35 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Fp2Yr654320;
	Thu, 3 Dec 2026 16:52:34 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb5a1hmj5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 16:52:34 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com [10.39.53.232])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3GqX4E25494070
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 16:52:34 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CB4A658065;
	Thu,  3 Dec 2026 16:52:33 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F17065805F;
	Thu,  3 Dec 2026 16:52:32 +0000 (GMT)
Received: from [9.47.158.153] (unknown [9.47.158.153])
	by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 16:52:32 +0000 (GMT)
Message-ID: <39b0fac7-32d3-4d74-a57b-997cae2a07bb@linux.ibm.com>
Date: Thu, 3 Dec 2026 11:52:32 -0500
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
Subject: Re: [PATCH v2 2/3] crypto: ecc - Fix P-521 scalar multiplication for
 small scalars
To: aiyengar1990@gmail.com, Lukas Wunner <lukas@wunner.de>,
        Ignat Korchagin <ignat@linux.win>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Jarkko Sakkinen <jarkko@kernel.org>
Cc: linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org,
        Erwin Pawliczek <pawliczekerwin@gmail.com>,
        Laveesh Bansal <laveeshb@laveeshbansal.com>
References: <20261128-ecc-p521-small-scalars-v2-0-0648f492bca4@gmail.com>
 <20261128-ecc-p521-small-scalars-v2-2-0648f492bca4@gmail.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20261128-ecc-p521-small-scalars-v2-2-0648f492bca4@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Vvy2kO2n c=1 sm=1 tr=0 ts=6b119e53 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=pGLkceISAAAA:8
 a=QfggKeMjAAAA:8 a=VnNF1IyMAAAA:8 a=WM21IOhUiehi3dPwuHAA:9 a=QEXdDO2ut3YA:10
 a=KawSF8pKvnAe-OBSxQn-:22
X-Proofpoint-GUID: JRCc-UjONMw_jRFR84VviEMe7r1X4Do3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NiBTYWx0ZWRfX/P/5lEHzrp69
 kqePmQ+tliBvKbLsvKjzir7mhjWuDZurIiov475W0lRniAnrU3h07P8HmdkLIOgP4rSSsntJDBY
 IybGBd1c/NLWJ3O8rXwbGHNs7hUtvXg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NiBTYWx0ZWRfXyRyY8W8+uYqZ
 Rtiz1XXT4lk+jNFLE7i3u+t92gUQgALKyLtW6fhe9Sy1vSVhZvGtxX+gNqrW+BFnV0M3XtWEp60
 UesLKscTxmhe5gepPaSG373qrxYXZVQrkUyL9fBD+2POjda5nwWyVZc+2GpumZEH4D+nYiOX+Kv
 3jTq7Sf2bl+xXZex4HDgby6DeDKA2H/TbLdjqRLfyucW/3+ohxyx+tCJ7ArzAudeLs4Qk+9UvE3
 VZ5jykPGipLyoz7nxgAuaxTj0FIk8TVFJX0EPDL2RtXTtciHyBC9g89qz3bgMaeogUY2wWCwMz0
 rCznDVCgZFfPlwWVwJXVziUDf7izmyI/Kw5LAwKpA+9LC6Wks/9ZQq6/XRl/Jy+cyLvbliOVXdu
 LrIqNxpywwmBhez0FW/PcRVCxkULj9tIrH56soRJf2l2SFawhiu/D3sL5I8JGYP2U1wBWGb4IyO
 QSDgot1SrQH5E5M3J1g==
X-Proofpoint-ORIG-GUID: wkjhGwO_d67uevRrEseVLK34G-WhGMmp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030066



On 11/28/26 12:38 PM, Arun Iyengar via B4 Relay wrote:
> From: Arun Iyengar <aiyengar1990@gmail.com>
> 
> Stefan Berger's commit 114e80437e0e ("crypto: ecc - Add special case
> for NIST P521 in ecc_point_mult") made the ladder run on k + n or
> k + 2n with bit 522 as the top bit.
> 
> For k < n that is always k + 2n, and its bit 522 is set only for
> k >= 2^522 - 2n (about 2^259.5). For smaller k the result is
> (k + 2^522) * P instead of k * P.
> 
> Use k + n if its bit 521 is set, else k + 2n, and start the ladder at
> bit 521.
> 
> The only in-tree P-521 caller, ecc_is_pubkey_valid_full(), passes
> k = n and gets the same result. Its ladder now runs on 2n instead of
> 3n, as on P-192, P-256 and P-384.
> 
> Tested in UML against a Python reference for small k, k on both sides
> of 2^522 - 2n and 40 random k. The ecdsa-nist-p521 self-tests still
> pass.
> 
> Fixes: 114e80437e0e ("crypto: ecc - Add special case for NIST P521 in ecc_point_mult")
> Tested-by: Laveesh Bansal <laveeshb@laveeshbansal.com>
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>

Tested-by: Stefan Berger <stefanb@linux.ibm.com>


> ---
>   crypto/ecc.c | 11 +++++++----
>   1 file changed, 7 insertions(+), 4 deletions(-)
> 
> diff --git a/crypto/ecc.c b/crypto/ecc.c
> index a56a33e4eccb..370c60595fa9 100644
> --- a/crypto/ecc.c
> +++ b/crypto/ecc.c
> @@ -1365,11 +1365,14 @@ static void ecc_point_mult(struct ecc_point *result,
>   
>   	carry = vli_add(sk[0], scalar, curve->n, ndigits);
>   	vli_add(sk[1], sk[0], curve->n, ndigits);
> -	scalar = sk[!carry];
> -	if (curve->nbits == 521)	/* NIST P521 */
> -		num_bits = curve->nbits + 2;
> -	else
> +	if (curve->nbits == 521) {	/* NIST P521 */
> +		/* k + n or k + 2n, whichever has bit 521 as its top bit */
> +		carry = !!vli_test_bit(sk[0], curve->nbits);
> +		num_bits = curve->nbits + 1;
> +	} else {
>   		num_bits = sizeof(u64) * ndigits * 8 + 1;
> +	}
> +	scalar = sk[!carry];
>   
>   	vli_set(rx[1], point->x, ndigits);
>   	vli_set(ry[1], point->y, ndigits);
> 

