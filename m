Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600062;
	b=Wfdap+wrRMSrUpaS1XfGll0aehBK6G/0uAx8vaDBl6gxA+SW2kpVfM8oJqNsMmb15Bgr
	 zjJZb6vjOE9CjoxGG+iB5G/HhupRptwNHOzMmnAG0aHBCv53Zqy1bABze1HrpfkPUQbRO
	 3ejjxQa8QaoTIEfGoulMecNbGgY0zfPD/tuEtyNl+D9idSdgvioLARzwQ7Bfss2Q+7alE
	 1a4kD8EZyW/5bDrdNvLqkaZ6jWmh+rSZBvP6XCqTVGBBhur3/JUdLX3MtKPZ/rk4IZxTF
	 eqnCvtQwVoX9IsdFYU7F+54uRJW6VHesPSndOmrv1jdzHY8bW+KQU/eL2YajXVLgvWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600062;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=;
	b=rp6DqgDunkhn6DHRQ2nw0bLDBGJE13qcOxz5RbuciTs0a6EeXvKAFmimVN4/FpzTI7fR
	 /VBmxyNh8gXqUl4rBVABIdC2I0rdlnZ1DZrP2QNBue0RskXUgIfYc87j5YOmxAdKfK8WA
	 QWXwMiVvC7+CC+Q2StKTOkoIX9yEGcKuA0Zy1ah4QQayqFQnRrKZMs23zVanoEIrDGb6J
	 tErAH8MsLOL1GLNRFZWMt6orSOUkEm6zxyfBcZM/QWsXVKoK4OX7Jtveq3VuR6iuEabFF
	 uue5hvLIf0OTFv/dxd1Xac63/erlP8SRC8eM+FZsYpgMiiqVJSA8VC7gjaYIvNOL9sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p2PlX+Ve;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cARHhT+x;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF079606A33F
	for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 13:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF079606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p2PlX+Ve;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cARHhT+x
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg3gu2620333
	for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 13:21:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=; b=p2PlX+VeIaqGn4YX
	/6QsyPCMX7Sj4LmJJawSLvUImVC49CJ3NyFV7nuLJEINBUjWqj14Q33ZdyDX/RBF
	Ak3yu4N7PzcM+71jYB6GwN8D8EjD6SsKZ8I5JNcqLKHahp3o659mt61XTKcdvwk+
	APfpy4TTIXcEUfKndLFSOJlU4rDdJvuvL7Ae28ZHowG0FYIGCbVfzDCXdxUWrGFV
	bK5fXJPLq2C1YUJ7PZtGSqtdN2zk0KU+QX7ezVQhawwhPboA9xj+0UoMfgjAfusV
	cZoZsS/3O7D13xHT0CHXSFkO+v5qDBGkVNWYZ4w+xcKVT8vlcvHylRrjMCf3mmQY
	J/kJ+w==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7abutk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 13:21:00 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f1a4053a0eso84873e0c.1
        for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 05:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797600060; x=1798204860; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=;
        b=cARHhT+xblkLHG0slkR+eSkHnHbVND84n7WcLBo+Jcte7GJiCBupmxXek92kYVPCx8
         96/K6T53Y5nxtrNFkfIsPHW/KnX7vGi1f/hrjH6Suo47Wlyt4t5XRf0wrNISEZIDc4SZ
         xwTuUSJoB0bipoBD3gvQHH+F0+v/yAKQfFsVclsRQFyz1yAjJWyop7XNFKHqlel+1qh+
         IcnN89kO0SBbHSMA4EpYdzInCZbnOOa+vxReskLV590J8jTASNOwh599snMW8usLYO+q
         CcKUIu73iJl4O5a1qZlDxUkMGeYlzcVQDedH9Hq0KDFHXZn0rtPjlgqdhFb0lQ+f79L8
         1/XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600060; x=1798204860;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=;
        b=H1/xb3r0AuPNa5p9OmqijmItcyCfC7ANp25ZtkJArYkariWHkF8BwkcvCL4XZps75l
         PutMQq/K7faix5TgLiNygrS6fB/BLHaJv7g4+KQxAxr2Uerj1vCuP3H+zdDQzs7gc19C
         f0cZrC5WPbDDf/zf3r0c8BWscPPSwoPORJcf2Sxc0i4pNyGNBGDB1pw6eWA7ZnwXBd+u
         2xln5WjNJD1Yl/MfXsbTkdGWQLja0rTOcdIybxy3ZoYC+Te9USNDecOG4qwT+rSzUY3G
         /Mbu6y+DBAWE+9U6j7yH083yxV10EhbrM2TNWnGiGcfaFtRDYKlwrFlawW8KTkjhFxLS
         kPQA==
X-Forwarded-Encrypted: i=1; AL+hErEUaHOspCvfTeWphIWW+swNcucpqr1zDCPe0FWuMKvMC08g2hXqX5Z9moSfiD+63c51U9bkNItCb0eYc58=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvqLqibSIzmabTDYixWMbFre2J98dVYmDu3zgV9osR2UgCjtlZ
	FaoExwrGYL5w4BoE9JSakn8VwKssRv0bVcePrkinaqsxT5OfV4H7y1nrdDNj0brrkB+y06LUinj
	7Dbr6LDy4zU5WR7lahxwnowVphAFnDIOjs+GuAmCjMUl/MsVN2DxS/bu4gh+5aDXK9rc=
X-Gm-Gg: AZFdTZf4KTY/mGNn2bq6vsqEtPlEbkHpSuBZn9/fHXzSBu6jXJfL7qcVSLIw6fSmnMj
	ikFskWHqDdAfknP14Gp3Bgm7pCFNEELd1fE6v1inHfa/3pjGQzX2/ztIp8TQP/YpcQDPXpBKcnr
	qnfbxeiHVktxwvlkwzET1Zo9jx3rAS4hOtf3ZPDusC7xoKOnVkThdfOQ8nsCuBfiDqG4TM/dRgi
	L1KunuFr6xP83UvJDqMOs+KSWtn5UMmk4+MKfXnKu/si0d0o4nwk1SYNqp4Jsf77dZBDo+/HubA
	Zy1HmYcukZ4s2OgeOJGvkAIX8CT1zs1gm7JC/mQpc9uarox//lC4t9Zrjg57UnjcV0bUiiz1sDk
	ppu3ey8pwSoDa3dvWEbyW7Rp7ZpRIrv6oNoJFd4eI10fq7v8tZjdTTN56Ua08Kxf3Lki7p+GIJm
	+Ayd6Z4A==
X-Received: by 2002:a05:6122:e004:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1bfb8ed05mr2786907e0c.5.1797600060239;
        Fri, 18 Dec 2026 05:21:00 -0800 (PST)
X-Received: by 2002:a05:6122:e004:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1bfb8ed05mr2786860e0c.5.1797600059679;
        Fri, 18 Dec 2026 05:20:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cadeb9sm267971466b.7.2026.12.18.05.20.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:20:58 -0800 (PST)
Message-ID: <b44270da-035a-4ac3-b589-ffc420f2c682@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:20:53 +0100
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
Subject: Re: [PATCH v3 23/23] arm64: dts: qcom: Add OnePlus Nord CE 4
To: Aditya Choudhury <mail@inferno0230.in>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Srinivas Kandagatla
 <srini@kernel.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Krzysztof Kozlowski
 <krzk@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
        linux-mmc@vger.kernel.org
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-23-33971f121835@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-23-33971f121835@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b25333c cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=nBubgT0UH4RciWPBCZAA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX17nxz+b6uD30
 YPzSzBqO9444btqmBYhMfLAf/wYMeGUsggCH1GKIknsxB96UpiLTdo4rMizea6Knu9siIgr6lJN
 ZGlLFaLkO5YUczpNhcL/vSEFMFFafeg=
X-Proofpoint-GUID: 2YfDMA-10t3x0aUKnCZZSqocBS9klQQl
X-Proofpoint-ORIG-GUID: 2YfDMA-10t3x0aUKnCZZSqocBS9klQQl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX7JQjO40+8mq7
 qyvXZkwLYGcDeVp1logKzbO1Wu/XXmCPPDMWj0k+x6UTyVXAlG6Y8fLp315v3L1zLJ+LwH3qiWB
 mvtaFPpN9yBAKj5Y2WNwHlmTXuYy5Uj30kAlYQPY2/taXt3HSPeIT4AkBvi6cM9NsV78PtajJUt
 TmZO3cX8/pDm1FImR5RVKv7TBKRlxKzFhOZf87JbuD69aUSUM0X9YXin+I6Me1cTx+T3uLw1CIa
 d6gdcs7oN/mNB4jGNLTolT19NiBwEmKJfeWtUrlUGkFfQNcezU1wWpYWrIEKOY9t/OKAW0PZzJw
 cwGwZGc6MrJYemNbYCGyhMD6C1kPIKe07SymtlsaeMFow+F69M6giO7k12elCKmfYoxj25/g6nx
 LQNBnuGoMeDVNpoEHd0yvh5g59Hb6iSDRoMEkYb0tvuHJNLYf3DaWzYWRlUSASpNQrtqusLOTiB
 fbFplYEjUzJfCirLuMQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180053

On 12/18/26 1:25 PM, Aditya Choudhury wrote:
> Add a devicetree for the OnePlus Nord CE 4 (CPH2613, codename benz)
> smartphone, which is based on the Camano/SM7550 SoC.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
