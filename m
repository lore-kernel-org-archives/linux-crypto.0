Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337946;
	b=4i7eDzIe5bjTyDvm6jqqcFh1vD+ICvZG9Ie+ANktNE1MniOsZq84MA46Kd9RW80rA+oH
	 5Jiqh4WcarNaTWRAt/ig6aVBm1fJjlQOI2H6r86Gn9Ot/AoG9zt6hp4xt3PIGJsHnESi3
	 GH6XD+4D6pj7invuffovCgLolVOll3r2w7pHtqPDz/+vQmLj+920F7Mju+laaGUcp1wvq
	 5kPRHQZHIZ1Aegj24qve2VmPqqLzs941YbBEEWja8VSLfkJ56WSRCPeV39kt7rEhT2sE6
	 0/6h5Wse7Y0Y5Hu0qSryDGA/ULHC+l1j2oH4LzOnUihn6Rk7TQ31neieYZetAHISmyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337946;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jisOBsymOmWfueR91NVJcgK2g9PGVKffGZMmZe1GsZQ=;
	b=hhs/kSTg/sMO7Fr2b/1MkddD9VXjOH6Ozvgr/Z1n5UmmAydY47J0fMg7VdtX/qXv1tkm
	 LxQVUUiBOGm1nypfkYLIWfh+qGzauYDzMghht6JgH0fRJNmJTrDnXD4nW8p91jnzve+o6
	 ZvrA7QUl98BN6XubGiTieDrOZrBDifakPkeRfhfIEXk2dT+XX5rEw0jrALE+cS3SpzuNx
	 rIR0417mRjIUUvN3btxPCUcttHZL0Awnrp1BG57rrhWP9BDUYDebRYnaylNnDC0jDgGba
	 aVAWI+G5f4md4/XD19NOiU9eLkoGS6B38g00qoAMG8UKPGnk3MVsdqV7633m5K+/dqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MkBtM9K1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aQCk4eQ1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21DC3606A329
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 12:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21DC3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MkBtM9K1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aQCk4eQ1
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFCJJL72475296
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 12:32:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=jisOBsymOmWfueR91NVJcgK2
	g9PGVKffGZMmZe1GsZQ=; b=MkBtM9K1HN0KwcIaIOhts5wpl44vDRmZIzbpOdfN
	sOlP8dHuvCH5W5KQhbzR+Fu74qr33UAe3ieZPr6fLvwfJyhHqTc3tK1btIg1zWL6
	adqZr/8tdJvw1XJPLBta9g0ipxCcoymxkuo7YRg3xGDSM2/iVMp18ZCul9OQyxcG
	qlFqF8F+BT9FBliK4qpnzwzfDFEii72or4KZuUYVuMr3QT11L8E+M1I0mXEdzDlp
	6+6DoM6N/3VRdAX/Ir2vTVnZhwGlHLsz8g+5Rvx9HCXv9CBQuLMO3wMVTi6bN/L9
	M5VMvGpKXCD5NLL4OAqwXJGrn4R9+XIn+PM0ew4hQzOppA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy41x7k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 12:32:25 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f033ea9894so222514e0c.0
        for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 04:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337944; x=1797942744; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jisOBsymOmWfueR91NVJcgK2g9PGVKffGZMmZe1GsZQ=;
        b=aQCk4eQ1DPUWt4CR4nNMJF7BjL/2rz8lyk4jtB2EO3NEIHZ/x/V/rlFKBxC4Rwc3BE
         Iukb21gly2aosFyh5b9Lt7NuXIGc7xo/pC0ZZp80eRYxwoUYJ2zjOc2JDUaKprfGJ0VD
         lPwpp/L8HmpvBORJsOn3Oz+PFGBMohH//F2VZ3YHnOmiCHjY+wXrfovp3p1IrF0v7mqf
         N7s/9N3rTRJjC4iilU9JezjQGFpHczA5/OKBUAbCKxMv2YpZZEDVVTahCSORonMvbK2/
         o2KhdfgncYJFWSzrjQDLYjwJ5aYtETAT0Jt+VSqWeYz3bqBZ36CxttZTbVwCAeY/S6LO
         LS+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337944; x=1797942744;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jisOBsymOmWfueR91NVJcgK2g9PGVKffGZMmZe1GsZQ=;
        b=u5xvHbl+qpem1f64yqBhomq46WFqROK/aWJJE2LieIyj/G42hqXfjIEo5Vq4v7V4yv
         t7bONqf40qSVG5xvGIegzU0uOCK3A0LOpsG5qeyMJpQyjoFkiycxdEbFdAgxKOsHrgZq
         fB+Tje5MY9ONNT+t0y+o1oEtbDaJMlZ12A/f3Ljyff1GvBEjlrInWwAZn4ObEVO3lXpl
         7AOCH8KVvbvUDuR42lZzFM/XeolQaSx1vOPo7O1uvicNvNgX+lGbVPlh+sDzvZwuhlW1
         P/R4UFhsvTXYJQ4KmGgC7jLdGDcWo9QAL4Ze9jdd1dNQrBsd/WInE8K7VGTYesZdYots
         VxHQ==
X-Forwarded-Encrypted: i=1; AL+hErHfsuAUD5tUodgmtIejH+P5HBtecgx6U7OgtmXlGFPS7P98I0l2y3Ee9YRCMZiegCGuazPl16I/buDWBDw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmKTFhpHnt3/vKPlnOZzvyttCDva4Pw4MIC0Bf7oMtk8U1w0Cc
	A22wi154lYWNndNne0REYuyMHxbwlWFfnNjUr6XG5txRjwDIu7G5kO4EO1ZejgI+es57IF31Enf
	QITOccONWtXBtY1DiKUCSzMvTqfFRtbdEzMLUW5HQUrf4ivVF0rmFUc1y7cH7+iAbGU4=
X-Gm-Gg: AZFdTZe8FlqC04lsbq6f+yGFwuNctKmyG0JOB+zPUkLOeI9FozGR2CvErNeSrtsDebT
	kV5dmNMZcBQ6WlvalNboGGcklD0UUsKJdiBqHCvzj2cJOMafDQEJ1bZeEiaSvo9I/WAjtxWCHlt
	GrTwoOH4Iwa3pCw8AFONkrAbO+rD2B7sc6wdcC8BJFdnY5McNRmDNzWAK7L8JWMk86wzWtDQBUv
	BQCRxORb3bIhsG9UL374AOyYJrGcrrPrt55qpDcmXmPI9eSfM7ZG7HBHvJF+4vtUwQXI4EfwRfU
	xhK67S+GnXA9kU/eJ92CKa5FUAfhkHsTPZtxEykq71CXX+vH3gW7yWkR5O2sz7SLjNzeyLkA8+o
	MdhEPCwx0B2BEKf8esGG93tUNq8KOqW6iGovlIGA9TgAsNgorz7+G1Syh7AHflAp4IbXFN78rcw
	==
X-Received: by 2002:a05:6122:50c:b0:5c8:46e3:ec57 with SMTP id 71dfb90a1353d-5f1800a4f62mr4152257e0c.1.1797337944090;
        Tue, 15 Dec 2026 04:32:24 -0800 (PST)
X-Received: by 2002:a05:6122:50c:b0:5c8:46e3:ec57 with SMTP id 71dfb90a1353d-5f1800a4f62mr4152226e0c.1.1797337943508;
        Tue, 15 Dec 2026 04:32:23 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b17sm3695339f8f.10.2026.12.15.04.32.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:32:22 -0800 (PST)
Date: Tue, 15 Dec 2026 14:32:19 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Srinivas Kandagatla <srini@kernel.org>,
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
        Krzysztof Kozlowski <krzk@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
        linux-mmc@vger.kernel.org
Subject: Re: [PATCH v2 02/22] soc: qcom: pd-mapper: Add support for Camano
Message-ID: <njofoi5kfadenksoiz3bfov7qjsy42fsjmxsdywivtpneilpjc@oqbbersdvuef>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-2-05cf157bf454@inferno0230.in>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-2-05cf157bf454@inferno0230.in>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX6HO9CuetIpa0
 8pnuob67RNDzpOceYjvc1hchsiUFdrng+ZMdiGRD4mTT2ZMaJDNoOM/EeSGfTXy5caO9ZKcYUQO
 Dliz/aWHxRkOHrEHe2GorYWhAzJGJ/M=
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b213359 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=pcp_vEgg3rxU9ewbONEA:9 a=CjuIK1q_8ugA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-ORIG-GUID: uYePjdRsNXAUmkTzaDhXwSX76mgLd_3v
X-Proofpoint-GUID: uYePjdRsNXAUmkTzaDhXwSX76mgLd_3v
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX32WmLRt6onOq
 nAG8bm3t0inzZokFRwQCF/yPp7rJQXpfKz95Jz/37mwVvK/AHfQRh0WD8O58CWqqYY+IV/+Rsde
 AQwSSDBXdoPUedxvu0F7p2NwuoNOIP9d1V58UE1drPeGFXn1NflzdcEoaEx9AMTV1jFoc3t9Srz
 ehLbe53aSMr7Uk8ufOax3b9mhUhZujylWWmljDUnFQNOzmNNvs/rtXomIUcS7FOesRFXnQAyMSc
 /VnlMMzxBp0yyJk2aEicJ/ilvKwcYN/LXGMRsCDCJ+mQbCpNVIeGlu1tsrWAVN7JR4nQVieemFH
 v4Htzl31YR3oUoOOkJz8mxbT0fSXMy74pOi9Ms/nRpezEaETPpfQU/e1mYT7RkjSe0QtRs1Tte/
 pjl4qp9ZO3OPISUtAx/eyuonS6YCiA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 suspectscore=0 malwarescore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150049

On 26-12-14 11:06:20, Aditya Choudhury wrote:
> Add support for the Qualcomm Camano SoC to the protection domain mapper.
> 
> It has the same exact protection domain configuration as SM8550 SoC,
> so reuse that.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
