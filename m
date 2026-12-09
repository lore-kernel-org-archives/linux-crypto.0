Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831145;
	b=IFb9F783X3+lfXkvaPZrBAYZ3SUWSzkPvEddXUXz/6pEUAtnCNg/PGSNpNGvFH1yn3p5
	 hO2pwJDE6W3CMOWGCsjkrHYSQyKgiZLUfRzRvyq8K66/E66E0jmFpidKHO5m3gc9CtMez
	 nOxWabuCLq8DhO2COPmhf//WmyHFg1SVPKzr/2r8TKo/qm3nyTMAw7Gm7/MgKDnNpt66o
	 tMkatPW4qZVdaOHlqkhuPYYeABfVOgclJwIoKPe41C927DRBg2BknrGV0GlnGu5Z0yIJp
	 p24JA2owZ3CkXatvKdWrSr6QWni18k00eIggNYuTqujGWlIBFqLWZbtrO3Bdlb1PsTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831145;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sxTGXALZJ7JENmVnMdzvft1KsGl7ybtEKAf6b74A10o=;
	b=l3UH5N6vGNuxc30ZknXwNHXhmwH68JYlQc0CYDXKkf7tzDoFJULZo4UzciXqTLNV24KQ
	 q7jeolDeZzTotM9oIUgunB0pLwDZdBhFFqka0Oi+KcZssnVUsWrQwpVh+WGZpTA1D3exj
	 MRAJ6EYz0Otnxp7/rzWQmcpVow0jrYLAt9bKGUQBedz1P0EfLB+J3c9iMVcmjla8yfkl1
	 PFBpkMhfvJkkrz/Si4U5T4oQrai5XKhcBX0ZBJdswj1b/wjqirDd0UN+P6+kpXpqXANyF
	 q11u/wNRl+0w5w67SR/vs/r/ZB3Q+10DRRZKGym2olE3y8iuxbfAbCy51KGgMhfcgqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XymdgO54;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MT38cNjd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AAF2606A32F
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 15:45:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AAF2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XymdgO54;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MT38cNjd
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASjbp3088203
	for <linux-crypto@vger.kernel.org>; Wed, 9 Dec 2026 15:45:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=sxTGXALZJ7JENmVnMdzvft1K
	sGl7ybtEKAf6b74A10o=; b=XymdgO54A2+aPhbf6f90dxTk4IREm5Rs+uEjKdBV
	uUDgyzx+FBjcQ/ReTCIu1JutkB6onyiYTvJgUf0rfQyMZ82t3q9MUfSz8C/2fcOF
	8b52XlamnutyPWFuPDFLUDjlIoj+jduKz9hE44RqflW2pFOUdJTEsoYupoPdfcpY
	hlQqft0S68MsXO/NB/lt3fj4dJ1Km97Umb0H20oOfOHPbOujbWL8pPMhipO756s+
	LaoO326TgrDGuk1KSGYw4WEpmR4KvA7698tzLW4AQvYWlfBtpHYITUujYAkdUnPN
	Ymv80L6Qh5KPRg+z6hUowHVoyQmsEDfQlbefPlhDbua8Eg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173te0e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 15:45:43 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53661e036a2so19321341cf.1
        for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 07:45:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796831143; x=1797435943; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sxTGXALZJ7JENmVnMdzvft1KsGl7ybtEKAf6b74A10o=;
        b=MT38cNjdvT6hSISAwCcRv6knB3zfd3zh6OzQ8e2dbZSGPMhFwMuxPE6Q9s7xiiBDyT
         2yclPeoPArM/6V4HdgbdocHfSuKwvfDhcw2tVU5HO8gXr3N2w+Gl0JfRTstYoVJZqvg0
         qr4P5LnPGst570oSm/lcrMKI7YKoLhC0jXVLYy7AWHH8jnDU9jbVV8pxweybIyOXZ1jS
         lSQud1xCM1yHayw7HSr5wT4DY85atMfx2Tpsqqskp/tMGwquuuQVhzxgxThDJQcaDBr2
         qaZ+A65LbG1gBOjoYbqOvTqkJSBhsw+LPIePWREix6KX52eukdzMMG/jdSFEZeDnGLc3
         mfpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831143; x=1797435943;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sxTGXALZJ7JENmVnMdzvft1KsGl7ybtEKAf6b74A10o=;
        b=FOooXszPGcclci0DBnF+9lQIaV+5PPOQxWXhOuT0FRry/I3cYLLstFLJFoq+GNZUzw
         q3Ub4IHseFj+Y1K6fHxvXumMn7B+Xlctzeix7mj3MgkHLqoeVVlmaqPO7baxYVbbj1OE
         9UL5VQw89ZFMaODM0IU4p43TI65/565/qbKI1TwIYJbbvIqhU05qjShRGqPThnDBtV2H
         UdKbEijy+z0s3wK21dyXX1uKXnndmXOk+8Tui0RRnUpwc4tymTt4Y6OPp+ywSusZm1oj
         3/koo1cRAoYcueBZJPYr4UlUTjlL33g+6YuD4UowQ06MLQh28EmEhnH0UQRduNaPBw5X
         DZrQ==
X-Forwarded-Encrypted: i=1; AL+hErHYtUfZXsjPKKKy+OQOQb5KEwY0yE40aNbYbdZlSiK9nc+1gkY9vMl52vlqxHhlPZ5PW03yR5JwZUgNNdU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5pPYRjMCh67mifhduJmqiDsdWmMOXKz5oxn2+TAtVWmPigwDw
	F6QtHbT/2mcS6D3+Kn5Ie04HktbXCJoIw1GU3hgBgmOCYNtHq+VjtxpSe9zWc8smJs/xuiiHx9Q
	4cnZy6TMKOojsrEBxC2LeuLncU86PGNoA0oIWmi2T5ydiDq6j9/H4QHGD/DoG+SkWwNU=
X-Gm-Gg: AZFdTZfHrjlgoUvGRB4/CAVigetqtu9FrU70D4BjpyCA5GoVtsHYjW7ZGye+zCA30u+
	F0x3yzQY8azN2c3DbRUj/yb0QeqtBAKb3h6Qg4wds2B1nTQMbUNC/tXMkcXZIVeVn9z/WW2boyW
	F52b55j5yXSrbNckJ9YpQeD5R4QouGk+3Av3TnmTM5+rbc7i8gx0qBqOCo8W9tmY7x5qWRvu03g
	cI8NS803Tad9VSJdozm+LwnWFENbc525rJjxuX8xujalGCAR3u2Z6uzJM/mVL9RNeK81Qx4krlg
	jI9ydERirxj2ClvLXB1o7BLUIgnNmYu3wQNSfZO1Uyq1F1L7lgWWW8cktb5+tZZexRBpkPkAXN5
	bN6m7wHjPB25l/vA+Cuvw5/kh3OUYqhTvIbZ+N1xgvc9j3kVbyTIconSqRvsuL9ZH5o2Z
X-Received: by 2002:a05:622a:408b:b0:536:c00a:b7a2 with SMTP id d75a77b69052e-55e7da50926mr41900171cf.46.1796831142480;
        Wed, 09 Dec 2026 07:45:42 -0800 (PST)
X-Received: by 2002:a05:622a:408b:b0:536:c00a:b7a2 with SMTP id d75a77b69052e-55e7da50926mr41899291cf.46.1796831141874;
        Wed, 09 Dec 2026 07:45:41 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:2e9d:5648:516b:2d75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed0bfd8sm51769655e9.0.2026.12.09.07.45.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:45:41 -0800 (PST)
Date: Wed, 9 Dec 2026 16:45:38 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Georgi Djakov <djakov@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-scsi@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v4 07/12] dt-bindings: thermal: qcom-tsens: Document the
 Halliday Temperature Sensor
Message-ID: <axl3oiFRf6zPAylk@mai.linaro.org>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
 <20261130-halliday-dts-v4-7-8bd36ef89b74@gmail.com>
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
In-Reply-To: <20261130-halliday-dts-v4-7-8bd36ef89b74@gmail.com>
X-Proofpoint-GUID: t7Pnz3Vh9a91IACf8jUe6dQSz1GoO4If
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b1977a7 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=pGLkceISAAAA:8 a=FpJZ3zaJYtZe58H0xY4A:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX6bwMZsbLx7eN
 VuWzAfiiwys3+TcV5mXGJsItquqkmlETIJjdpTNlOG82soNDGHQ2Rkjn/FFMd7xwtkaDQapjGh3
 NeBROKwhParzE3fBo9tYa7/H0BGhJWo=
X-Proofpoint-ORIG-GUID: t7Pnz3Vh9a91IACf8jUe6dQSz1GoO4If
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX0NqKK5OT25lo
 cJ+C/oIIIqF1NG1IB5UDUFHg6YEVr5v1mK7D2GncH2Qiiyjasx5IfZUVXs7RJhY3O9A1Z0Dl8Kx
 JY8RqEjSh2XokBlhBL8o5QotldpRID+DQR5twAPQKpbcJnrexSomSgxCOeiLgaN2jNWi9oVR8fr
 PQDtVIuy5RHvapqqfSjzgFVEJSrgghSLdNX7SLDwAHgt6MMu6zk1jELq65nYkpOuYV1K4rSKx8n
 2copFW3AoGNxcIAzxzZ0IQ6lsJTjV2+sMhxjtZE77TNFWAMXxDL6FTXltYDaB1cQE6oSuZhHY6u
 g3/jYrVyAFd2aqA+y24Rncq5gnn2WbVj+940Ro74hH90xWsPnrel3ZN0WwJd2CNLBkQmWsXQ/Rt
 yuQ2RzppG5VWQi3ilsFFY4CcSwIPS5v+Dsi4oRjjHT3nObwQ5oQ9PSimjGMFIgfPU/wNyGdQ8K9
 Xdnt70lW4sfBwhnCt6w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090058

On Mon, Nov 30, 2026 at 01:46:21PM +0000, Stanislav Aleksandrov wrote:
> Document the Temperature Sensor (TSENS) on the Qualcomm Halliday SoC.
> 
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
> ---

Applied, thanks
