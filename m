Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809738;
	b=g+4bRYiHZ9bzknQgqMmNQIz7K+f0owscuA0SjjWZngFYwbBt/ZT6jUczuVS/dtVP91xY
	 aPjLK0PwL5ATDFmMd8/frsZpo0cqSwxVtlReyI0eUsU9nsKsARJP9ockVOlzLT677S58L
	 R+6XKEUdz9ZupUBCAugSeZK24Cary5bcCnmedAA8Vzue8gUdKIhx1YXilEZwZpfIg1s3I
	 HT+bNE8JE2haNbMAPr1EdIan/erENEnxwoHzUrXvwPkTsHC3JuV5YMz7JarkFTK/pf5Sa
	 xY9bMlQqkv7uDlnTD8A5VXhvgRG6xwAU8qI7gFAKpJQ7AHhbVIk7TSigYZqIKJKzDSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809738;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=K5CMp1TONgKrywdBFASpF+q8KjhAHM39KemmRpgT0mk=;
	b=ee1W60jRHLHKpBoRxRt6gCqAAUvh3ZpWsP60eDKEtl9T/72WBmQ9ufETz/macw8IaAOz
	 fLpGMVS82OHkOxB0SuV91W5YYs0CbDy26lJ1UmlR8DkyCntznwrWtOs2UnwtD+aV1xMcT
	 JnLazbDWec9gWohfMGTkNbjRHr6w35HZzWkEnOBSo3kIJXfhLJxD1V4UzoNkTraAnJkVg
	 N2B9sFCV7r2tNiYPD3LcptzxD4EUIDTsrJ0nAiSUjdf9eiTnGBFJ0ZaQFPKgfuM0tubNp
	 /n/D6hkZlk9kaE5EnteY/gdBSGdJSplR8EiznId/++/CN+NMMbY2Gx1PApvrUiCGVuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=li0QG8i2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G0CohdQ0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2515D606A330
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 09:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2515D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=li0QG8i2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G0CohdQ0
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aKXd568928
	for <linux-crypto@vger.kernel.org>; Wed, 9 Dec 2026 09:48:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=K5CMp1TONgKrywdBFASpF+
	q8KjhAHM39KemmRpgT0mk=; b=li0QG8i2ahCGyNssikM9/ATX5+DRO6Qg+yrBnK
	sU7LQl9fEA68MLbbosN60ZVlQXxeefDQHQ+nUR83NSBM6qXKktBRkvZ/QAPNGeb0
	J47MIDCdEstPi9Z8kf7dS8+LkmjPRMlDNdPmBkPQqPHvGWZi7FDnfR3gqQZEhIFS
	pVaSaZEyfFyKPwQr2gXgAVYyD9nVJsgLssq+HOSWyFRbxCgwytbSivG3nbhSmKH5
	Bchjuu3la1yiRlaey8Hgs3gqsKMlbCpl3BI+vhcRIxcblf/ldHgWjfd1I53kAbU0
	2v+/du5SyfoKC98RERK0PaRYyKghAwkMUlxluFwwbQt6SfKg==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerfh2rjv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 09:48:56 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e0ee0db35so556908241.2
        for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 01:48:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796809736; x=1797414536; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=K5CMp1TONgKrywdBFASpF+q8KjhAHM39KemmRpgT0mk=;
        b=G0CohdQ0EuEveWhUNkRKlilMQfGOKnXNdIzuABHRm2/VE4gMGGcRs+JPfjXEGwSB8C
         6BcAv6mLHMvyFDGl0w+wWB0lW7ZK86IxUjdtwo2RFRLa/+cvRPAJQzzrTXNsqwczzPcg
         HdMYebmCjERNJxhEcJo+PHCjJAY8uSg2AxF4mSEGgm/mqKAqGc5l4lRPK0PJX8Jheuxk
         stGksZ7QbEj/A/hSE4od7wSnGMvt4gTuWD28XWobrFIlxERQqIMkPcvaX73IemOR2iB6
         zSCOsk0HBdKlVauB6ctcObv+fMyLUEfOwAWiz293GaNPXMD1wv4VMN0jHyd1imF1LbKl
         nipQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809736; x=1797414536;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=K5CMp1TONgKrywdBFASpF+q8KjhAHM39KemmRpgT0mk=;
        b=Xyiw5JRbjlUEYF5W2paOT0ERMTahTKLX/O4cn4XHvDLoK/ChE3LdweTNQ1K2/XaZS1
         8E0IiLaD//t+CRmQIw+WXOntPn41/5vXLVLTsVRKIdwtIHZN5a6F5pPhgnc6SLfJA1ir
         mPo7Bk+Vxy2hJF7hh679AMgQfkQjbTJXHJF438kP5AdUGK4vKyyKP09tce7qDXo4ties
         785dmYXaVwJwZff6QiSS9RqnYEmsECMAzD2Q/LIZ/O3BxYqMEX7Ly+XfGBUfrtzYrOkn
         WsmDPD90z2G717rtxZFkhGD8uKaugUKze+WIEKvc2kErJYaJlb8z8HD7CwXUbe3j7I/H
         rNiA==
X-Gm-Message-State: AB4q+uFCShdnf7F4EALzXRA6kNdMTNoOvRzH5lD7+0tHNhOHTgsir7Ve
	FgapBU6pD2Y2ng+9zJjcwwB24d0OPKvCz4LcRkRY6jzdibRXd1YvyvHz7IVyR4FwGegwIjMiCKM
	Wcm2uYnQblKrRlAalmRgCGGdcHwDf99/UPpIJyg+5FVHYQaBSjeOwlwDifl+BmlpePSo=
X-Gm-Gg: AZFdTZf/ZgOfYdF6+yqnxXDkTqrzvtd9JIDKjBHqQg+i5wVNQrkzcRHDLIu/XygOgKr
	iys6GiMk9EZ7PJ8L/JvZogDUhqMwIublrLrZnUC30DGrrPIVCw4C+0pxXNfAzPas51k4zYSV1cM
	KveiwBdpQanyXObV8QrPxaknCQkASMcCwfSApUiqF/UuOLWjIGAqpTTEUtEYFbD9cxFfD2V40fY
	9YW5VIV7w3+GY6jSBv+ZZonTRDusgsOaOG+zyCmHOBqVfjhVXIa0Z9C0AIbnC4bKgvckxZE69xX
	5YHkDNn98NaE9uApIp4q7fL7HGghmApAN3HabwKvjOup4GvMG/my+LdQ5xdrW/Bf5nIzggIgKyR
	FdURfFiD+O6pkPUuCNIXtv1RrpUX3EiNZIv4MIW2vwA23Srm4AUVDHYsBlVd/C2iKzE3y/nT9U2
	Lqo3evrfTwN0x0DvgTywNrGxCLCbY1GsVeWgq1vbtb+4np9Kovia36WiwG0Rmfizo=
X-Received: by 2002:a05:6102:a4d:b0:7db:320c:8f3a with SMTP id ada2fe7eead31-7db48fc13c2mr729531137.27.1796809736033;
        Wed, 09 Dec 2026 01:48:56 -0800 (PST)
X-Received: by 2002:a05:6102:a4d:b0:7db:320c:8f3a with SMTP id ada2fe7eead31-7db48fc13c2mr729509137.27.1796809735513;
        Wed, 09 Dec 2026 01:48:55 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a338d12sm4888695f8f.56.2026.12.09.01.48.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:48:54 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v17 0/2] crypto: qce - Split the crypto driver into core
 and crypto parts
Date: Wed, 09 Dec 2026 10:48:42 +0100
Message-Id: <20261209-qce-fix-self-tests-v17-0-7845dd46b078@oss.qualcomm.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPojGWsC/3XUzW7cIBAH8FeJfC4RMzB89JT3iHrAMDSWkmzXb
 KxW0b57x0na9QEulkD2zzPMX7xPjdeF2/T97n1aeVvacnqVBfhvd1N+Sq8/WS1FNibU6LQDrc6
 ZVV1+q8bPVV24XZqyEWstyDUSTfLhr5XljQ/18Yesn5Z2Oa1/Pn6y4b77j6Met6HSquQIUCGlY
 vHh1Nr9+S0959PLy708pl3dzFHyXcmIxDnjbAuXXMtAsgcJsStZkWwN0mjy4LIbSHSTvHZdiUQ
 KrloHtULAOJDcQRp05/aaiLynylRdHkj+JsX+ADcvUi5zQQ8hVbADKRwkhK4URALtyfjgYvKj2
 cWj1D/xKNIsAfAW2cdUBxLo/xRoMF1KutaKZG6YTEhEo/4AbhZAvyyAva7gkiNmL62OLDxY2D9
 22JM+U8Jk7Zwp8cgyR6sfBmkdVNCz0+AjRg0j6xZ2Kas/RNjT7g2aqkkmQHpk0dEa1LXn3Xi02
 eocgh2evTtaoW/tiWfDkixDYEMv8dfPC2jl85vcZpevW+h6/QvGBvO36wQAAA==
X-Change-ID: 20260610-qce-fix-self-tests-492ffd2ef955
To: Thara Gopinath <thara.gopinath@gmail.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Stanimir Varbanov <svarbanov@mm-sol.com>,
        Eneas U de Queiroz <cotequeiroz@gmail.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Eric Biggers <ebiggers@kernel.org>,
        Demi Marie Obenour <demiobenour@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Russell King <linux@armlinux.org.uk>, Abel Vesa <abelvesa@kernel.org>,
        Udit Tiwari <udit.tiwari@oss.qualcomm.com>
Cc: linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, brgl@kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        stable@vger.kernel.org, Pankaj Patil <pankaj.patil@oss.qualcomm.com>,
        Jesse Casco <jesse.casco@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6589;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=UywkUlyCAwVVQq9uupDWXjcGjaA8HH1qkXKhamDlbNI=;
 b=kA0DAAoBBZ0uy/82hMMByyZiAGsZJAXI6sgynujoNKZI3xhZhyVPp1cBGh/INN1VtaOBeFFHt
 okCMwQAAQoAHRYhBJHlEy3ltUYde6Jl/AWdLsv/NoTDBQJrGSQFAAoJEAWdLsv/NoTD8BMP/RKV
 zhHPTXM361d5Fi4pOeJtvgbe185gG55qoda8G36zVFqwymLV2ziTfgdP5q2+AaEjTxN+01Vrlui
 +BJ6JNLb7/KCQ2tQTNBdZPfECbm05hqZldotKmmYZQFU5EQVFBcYUCaF8zU24wnmdB06ml/TcVP
 dTqqGV3MwM8Pk8wgO2T0C/ssQ//JxRUAvQrun4xB3e4Gk8Cjt/ekmOKI+9E5VoIm859RFLPto0b
 6Z8eg3SHLW7XDdjU+yM6PegI8nxEfWhL9nZv8C+NVC74avong0XIsecWa/w+hhJanNo0N+su89h
 jQKXwyzcgF/heZ+rxl8+J7idauPJlWOeCmFkQLxdZ+mjorzjsRg4mN5gRPxQLAL3QxSDnnAYM59
 d0pevH/rd6itcUj+g18oHjWycgpuXNA/WfCZl661L/30XcjrIdwzFnSb4+KjhE4JXCR2/NpCv0x
 3uLiBQ2uL3vtorRElaaGgzFwVbuyDtf3xhtcsbVFamqo0K1U8JiZF1FS31X/Ik8+A80F8oON64S
 gOGJm/xaMGUyxa0h2lHO1/WhxAZoiZtM0coozqGWWtCm+mz7/60nWwHnaYAIx9Yw6Eu5yP5yXay
 XZr3laaYOGrrT6fc8hscBIO87o7Clv3xw/sExvrv6oGIHqV/AJ6kr3wkaKxZ+JGQplv7mb3SeiE
 FINj2
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfX5p+juiKfMwIT
 KCV8ZTiUfRQUPyta5Dhk6eRUBFol0rgsv6oct5h7UEV4Jnef84UH4mpGuIpeS+mhvKGls+zNgWn
 xH4H4Nz/Tm1R8NnnLdfBRPo5WAlyJDgm4WtYV4WOcdXDpb24oB4vFlBLesiDFTC/OwF7hFjA6od
 L1tUzmwsmeProytkIGMmpP+EeAZL0FQwUBLaYle5MXqqpB/p78q/dp+PxAl3rn2037ma3gqUps5
 dyHXBDth0kZyHQkajOFDiLt5noHmdX46NKQn2pxGUcn453cquiLcOZRZyoBEBSmUMvEo7131J6n
 7+j2cXytYTM4WNKBrUmdZ4UzE91B0sjuJW5V+PW3HUW09qal65Z3cEnNDtgfVk5s8l8MnKBO4ql
 4IBIiZoktvDH36pR0lbpM0R/Z+QivHYdIFBmLSD7GE0CkRXxL322+d0TUZaSEP6W5aZ+253f7b2
 ezvlv7JPAdoP1/Bn2rQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfX4yWbeXlvKnay
 yQxeYO0jfzP+zJbPtlpLoYjjUSE3VNxF4P4Ce5cWV6hRctdNNR3ZfRCphU85Torw0953FdfdDYI
 X9NSHKFZrx/gpq95EzA19t0X/PjDRuQ=
X-Proofpoint-GUID: H-v6Z_vbuHLvAggi_0G30o1OslfXS1TS
X-Proofpoint-ORIG-GUID: H-v6Z_vbuHLvAggi_0G30o1OslfXS1TS
X-Authority-Analysis: v=2.4 cv=Wv++otfv c=1 sm=1 tr=0 ts=6b192408 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=4lbP6F_NndyZ5pvQ1wQA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015 impostorscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090035

Most users don't want to enable the crypto features of the Qualcomm
Crypto Engine driver. However, they still want it to scale down the
interconnect votes to 0 when unused. Additionally, more features for
this IP will be supported in the future (for instance: for secure media
playback use-cases) but this functionality will most likely require a
new in-kernel API.

The best course of action in this case is to split the driver into its
core part and sub-modules providing additional functionalities
registered with different kernel subsystems.

This series contains a single fix followed-up by a commit spanning
crypto and soc drivers doing the actual split.

Merging strategy: with Acks from the SoC drivers and ARM-SoC, this
should go for v7.5 through the crypto tree.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v17:
- Make sure to destroy the auxiliary sub-devices before
  platform_dma_cleanup() runs (sashiko)
- Link to v16: https://patch.msgid.link/20261208-qce-fix-self-tests-v16-0-e3e69a35148c@oss.qualcomm.com

Changes in v16:
- Grab a reference to the parent module to prevent the auxiliary device
  from being removed while crypto algos are being used (sashiko)
- Fix Kconfig helptext (sashiko)
- Link to v15: https://patch.msgid.link/20261207-qce-fix-self-tests-v15-0-3724c40c8844@oss.qualcomm.com

Changes in v15:
- Make the crypto auxiliary driver depend on the core QCE driver in
  Kconfig (sashiko)
- Link to v14: https://patch.msgid.link/20261201-qce-fix-self-tests-v14-0-7323f051aa50@oss.qualcomm.com

Changes in v14:
- Remove unneeded MODULE_ALIAS()
- Default new SOC driver to 'm' on CONFIG_ARCH_QCOM
- Split the runtime PM autosuspend fix into a separate commit
- Link to v13: https://patch.msgid.link/20261127-qce-fix-self-tests-v13-1-80b601792901@oss.qualcomm.com

Changes in v13:
- In order to keep the history bisectable, squash all 4 patches into 1
  and update the commit message
- Drop Konrad's R-b as it only applied to one patch
- Link to v12: https://patch.msgid.link/20261120-qce-fix-self-tests-v12-0-b5a2a44bc5ae@oss.qualcomm.com

Changes in v12:
- Correctly check the return value of __devm_auxiliary_device_create()
  for NULL and not IS_ERR()
- Fix a comment referring to removed ICC code
- Assign the auxiliary driver name to the auxiliary driver structure,
  not its embedded platform driver
- Link to v11: https://patch.msgid.link/20261112-qce-fix-self-tests-v11-0-b86a65ee7107@oss.qualcomm.com

Changes in v11:
- Rebase on top of fixes queued upstream
- Drop Tested-by tags from defconfig patches
- Tweak commit messages for defconfig patches
- Link to v10: https://patch.msgid.link/20261013-qce-fix-self-tests-v10-0-57162a38a554@oss.qualcomm.com

Changes in v10:
- don't pass a NULL buffer to sg_init_one()
- fix byte order of the imported hash state on empty finalization
- don't recompute the CTR counter in software for every request
- reject skcipher requests with a too short scatterlist
- check fragmentation for empty CCM decryption requests too
- don't use a static loop iterator (duh...)
- initialize the return value in qce_handle_queue()
- Link to v9: https://patch.msgid.link/20260922-qce-fix-self-tests-v9-0-b1aa742e79af@oss.qualcomm.com

Changes in v9:
- Rebase on top of cryptodev/master
- Rephrase Kconfig help text changes
- Link to v8: https://patch.msgid.link/20260921-qce-fix-self-tests-v8-0-107537869a72@oss.qualcomm.com

Changes in v8:
- Add a patch making the crypto driver *not* register algos by default
  but only if the user explicitly requests it with the provided module
  parameter
- Use the "offloader" name for the crypto IP instead of "accelerator"
- Fix device module table issues
- Make the core driver use a list (despite it only having a single
  member now) of child auxiliary devices to register to make it clear we
  have the intention of extending this once we start the work on secure
  media playback
- Link to v7: https://patch.msgid.link/20260910-qce-fix-self-tests-v7-0-cdbd2718af14@oss.qualcomm.com

Changes in v7:
- Add follow-up changes converting the QCE crypto driver to auxiliary
  bus, adding the core QCE driver under drivers/soc/ registering the
  auxiliary device and removing the BROKEN Kconfig label
- Link to v6: https://patch.msgid.link/20260717-qce-fix-self-tests-v6-0-455775fe5f6c@oss.qualcomm.com

Changes in v6:
- Handle all zero-length HMAC finalizations (like imported state with
  data already hashed), not only the genuinely empty message case
- Add an additional patch addressing the fragmented skcipher payload
  issue
- Link to v5: https://patch.msgid.link/20260706-qce-fix-self-tests-v5-0-86f461ff1829@oss.qualcomm.com

Changes in v5:
- Dropped patch 1/8 that's already queued
- Use the pre-allocated fallback ahash for HMAC transforms (Herbert)
- Link to v4: https://patch.msgid.link/20260622-qce-fix-self-tests-v4-0-4f82ffa716c6@oss.qualcomm.com

Changes in v4:
- Remove remaining ECB and DES3 bits
- Pick up tags
- Link to v3: https://patch.msgid.link/20260617-qce-fix-self-tests-v3-0-ecc2b4dedcfd@oss.qualcomm.com

Changes in v3:
- Remove even more algorithms and dead code in patch 1/8
- Link to v2: https://patch.msgid.link/20260615-qce-fix-self-tests-v2-0-dc911f1aad42@oss.qualcomm.com

Changes in v2:
- Add fixes for the full suite of crypto self-tests
- Add Fixes and Cc tags
- Link to v1: https://patch.msgid.link/20260610-qce_selftest_fix-v1-0-1b0504783a46@oss.qualcomm.com/

---
Bartosz Golaszewski (2):
      crypto: qce - keep the device resumed until the request completes
      crypto: qce - split the crypto driver into core and crypto parts

 arch/arm/configs/multi_v7_defconfig |   2 +-
 arch/arm64/configs/defconfig        |   2 +-
 drivers/crypto/Kconfig              |   9 +--
 drivers/crypto/qce/aead.c           |  12 ++--
 drivers/crypto/qce/core.c           | 119 +++++++++++++++++++----------------
 drivers/crypto/qce/core.h           |   5 +-
 drivers/crypto/qce/sha.c            |  12 ++--
 drivers/crypto/qce/skcipher.c       |  12 ++--
 drivers/soc/qcom/Kconfig            |  12 ++++
 drivers/soc/qcom/Makefile           |   1 +
 drivers/soc/qcom/qce-core.c         | 121 ++++++++++++++++++++++++++++++++++++
 11 files changed, 227 insertions(+), 80 deletions(-)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20260610-qce-fix-self-tests-492ffd2ef955

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

