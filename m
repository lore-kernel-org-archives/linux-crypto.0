Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300573;
	b=YsQWRqfaXWnrSw4O8+RYPCqLSBfi/h1PZ4N9aY8plHwW7eD2qt1A/FiFfk2tpKZNJAPc
	 4KxkcAKYIBGJkEmXlqYfhAmLennn9kr80feDjhIx8mp2ohzIepMbnOZfYdEs8rIofhEne
	 ixyOeaOw9tEKVXaOFDNVdTyi03hiYSKbZ2+KTmC+epVABVG/kuZW1TymIyvrKS1fwRbzP
	 FlKUE9+PHmM4Vio4n0mZEnQavdEyv3mPfI643cMNR23c7NDqleoUG1ecsyRypJBV8vBeR
	 fTRRpBNowNQjJz04El7T1eNnHTM2rtTtcyyW5ZmkqOwuLAsqKcAbaOmM1GkL+A1OlSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300573;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=I8AGtvGNpbewV3tdd2meuCtKHza0lXnNWH2fNv4kYvo=;
	b=yCj5m8aztF5MsMDWkN0OiPN242LlCMo39IeJnB7onsf2msTanFvpGaqshWsvThQuzHZY
	 Fc1XQT0yQiCqY48SsI2210ZWI9fPXFzezMKS79atiKoMEZNFXr7SQG/XVSqNfqRVF+Vn7
	 IdvLsmuYgtspGRHnRg1N0ZDO/eYhYEuMukjM8uztV04M7WtWETD7WDQz/tdsw9JPmPUPx
	 zeGjy6GXIzlAbe8Sg8O/TqpHyYXu3hD7ahi+Y592wU44UhcqsaKKzAXz24Yg3ci0i244L
	 wXLwCQUncf6x/8tzaLHalmnQXXOpQgLqN9L7eBw9IDRPzRZjr9xK9WA4c3t8JnizV7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q54bgsZ7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jWjmFng1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 657B6606A332
	for <linux-crypto@vger.kernel.org>; Thu,  3 Dec 2026 12:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 657B6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q54bgsZ7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jWjmFng1
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AFuOB3964787
	for <linux-crypto@vger.kernel.org>; Thu, 3 Dec 2026 12:22:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	I8AGtvGNpbewV3tdd2meuCtKHza0lXnNWH2fNv4kYvo=; b=Q54bgsZ7davPWWkD
	d2xLswtMKik3ACmJX0tNJQC5Jr93WsK3sN/dmRuOyAaIji68/QMF9FEKYwiOfeeg
	RkXv0cBea++Cr3S4YKNPMjPTRPPasO2eSmvW12sUoCw2AezWLZbie5gkBd2Cdj57
	MqwcrmJIybA91C4iWJMhu49oKMipkl05Vs2UtXpt+zwFHqlntrKXz1RRxMCL7UlW
	uzmT/QfBurBFdwgXxkgWiLRgiovImobJ0TvBtJlLNF8ZxmiFbs5UqL98tSOMDO+b
	89i/3u2Srx72rNsEkmhlc1znCvaltIbDP8ZKLTAXDFHdmhHXuASUJYniun3F3GG9
	ow8Wig==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395hg0w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Thu, 03 Dec 2026 12:22:51 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1426c0ee8so64232915ad.2
        for <linux-crypto@vger.kernel.org>; Thu, 03 Dec 2026 04:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300571; x=1796905371; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I8AGtvGNpbewV3tdd2meuCtKHza0lXnNWH2fNv4kYvo=;
        b=jWjmFng1c4coSE5vK2WUfXWrTFKSZpmfUHLBG6Teb7jG6jriXHIXC3y3TXFAAXV/v3
         Zjd3EwNkapjr55a5TRyCT3Yx+jsT7aprqUINwIZPCO1jZkvmNpnyoHVBqzRY346Pov6i
         Tg5fWePpQjDTY4gvsP5Km04wCN8ulDUto7We19T6hDJh/FG4OIEQOfBRT9XBM7jF2W0p
         ZG2MszYRWQtXsTD0Awi4KGQRyx1DAmpLaY9S4v+NbQ0cPzmQ4pVfRYnM+JHd5Y3V0Z/d
         vpvTyI6xqgGZ0BhGu7GrZXm2Hl8uhbURjukEUbmmXiRvjKbl7LTXoR6rar7muQD6CW/r
         X3BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300571; x=1796905371;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I8AGtvGNpbewV3tdd2meuCtKHza0lXnNWH2fNv4kYvo=;
        b=pEvFfzuehcy4btwNCfitdNGkXQJZKj7lwhpt3naYOSkJMWQwPqadDRllVjQ+yy+yiq
         mWd1R7gcebmN6xJk/2AqOXMbyeHZfbs7lhN6zYFJOLDDz+TIRilgkBoojpYnxmSI0+G0
         imGcDsb1Vb4ViYelSea0pmTA1OicJO3GUkoeVcQciLs5oQ7xPM6RBlXDtJZnRtPX7Ol/
         Dz7WBV1e728p20j1ni1jMATHgfbY5QjitiB6d3QdrAOWa0ATb8Lr6UzYLG1H5HkHmGPi
         BohLA4wbWv1JVRcz6ea2rsDMfKIaXA415NsfytV2dGCloBP54EA8zdIsSxe9LFDRi9NY
         bumw==
X-Forwarded-Encrypted: i=1; AL+hErEDJ+lxz8CxjnyOfn21fpHcr5WLMxtYlT+qvxB2ASeFwqY7MEQi8+0Q8JL/LR0sNPkQeMc8dyrHM4SshWM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rV8yss523ChuJ4btypAAsyz8hd7eN6i0ysy0YtbDny4m49tE3
	5bVuDW0AkDsGNdZbat5ha+ntDqs9/oz8vUkaK+U2IiD5Hjg8ReO3OtdqQQ2cR/dpo+Svj0xbRnH
	cXE8+9AyM3WFeuhxisZ8qjczQhcP0/bpHgJ6tRR1JJUmLUJZn7ZUMWDx6PUsIUMWvEYk=
X-Gm-Gg: AZFdTZeHq4pLhvxRhWvvp4AFlSpW3zLrteNgAnnqsSagInTP6UkjJ6efHdC1MDR6/zH
	ZPmRE5yklKpNL1yxftDrO7FXPem1QRK8Dh2yBwg6ovQnwsnxW0VP7YccjpV8RXV85zWtJbOunyr
	/CbMpZhg/RZoV46AiyuQEh0hGrScVLhEa2XBW4z6xDCpU/m/y2z5KQZ51va3sEELgCgi4eSz2BW
	7lPG/CXmdwJCZGnWH8cIVFKoFuhvtCxq8ohuStiRXOH47Xl7O6lDFUR3JqT7qi7V+TMZN7qnQ54
	Eh2I6u1iqLGUkGNj6l/wntmEDHsf7EoupKHM5NVSVk+BGa+B6i4YGwAtN+9uEEqiOMTXWm4LeSH
	3XMo2706W2MHPaeETsmI6Z6qzn83nmZZJc+rlXp+dxoLpb3JUBnNBH85aKlnVkMofw5zgKA8ocz
	msGybILA==
X-Received: by 2002:a17:90b:4d10:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3b41c852d1dmr45560114a91.5.1796300571038;
        Thu, 03 Dec 2026 04:22:51 -0800 (PST)
X-Received: by 2002:a17:90b:4d10:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3b41c852d1dmr45560090a91.5.1796300570546;
        Thu, 03 Dec 2026 04:22:50 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c764a033sm4320952a91.1.2026.12.03.04.22.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:22:50 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:52:22 +0530
Subject: [PATCH v3 1/6] soc: qcom: ice: Fix clock unwind behaviour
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
Message-Id: <20261203-qcom_ice_pm_enable-v3-1-86f79ce468b5@oss.qualcomm.com>
References: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
In-Reply-To: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>, Ulf Hansson <ulfh@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Gaurav Kashyap <quic_gaurkash@quicinc.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org
X-Mailer: b4 0.15.2
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b115f1b cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=ctY5mSvDS7tt1LxwiYMA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX69JM/3sR04ab
 3Xr3vSFrK6PI7YiC2lBapq40lXTUk1ESDcMWPFoI3UOozHvVln61BmJ47rwckSumuA6kyz+EjNZ
 LrcT9fx8/hFruYfEp+zO0uaA00U6B8qEKEO+btjmM4Jh3K2rTx2/ghi3UyOnNARoqoCiBeqxUVm
 Bbd+5+24YPNwrqFTVZxTDv1bR9GNXLIuCpSa88Wtv+Dvbetsqni/6CPyDQxMjX05utwGqfNfYln
 2xAQMGSnA1qUTA3ePDKL4VUzu/pwbFXWhTkDYU3yJe7FMGSKr0/aRCR5YHpTDxrxhlt2uGVKRDP
 kML1QTGldIFBZXPViwza1M5lp2eH5V9fH37f7kcc6TgdGYVL3hj9JEEntZq/PrwJO9wpEJEGz2D
 8gyjv+/wnaK5ddbiFo0ES/94tORlpRym8K6aThGl4IKKMiZi1yW+tNaU3oNDYdNKT+kZ33eh4W/
 63ltkD1RWU09BHfwsYg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX89T+eLK2vcGk
 zf9jXQQsDxYsYn45yzE+SZq8GEqxV5JzaaudC+vWIirBBUbZ9zWwTzYKaGe1/6WXy0bXSwqF2jO
 cDC9Kc29CjID35GgMOe2eOIH44RP974=
X-Proofpoint-ORIG-GUID: mY__Y-wA-rwiuDdh8O2C6Zj3J9D5nQ2I
X-Proofpoint-GUID: mY__Y-wA-rwiuDdh8O2C6Zj3J9D5nQ2I
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030049

If enabling the optional "iface" clock fails after the "core" clock has
already been enabled, the core clock is left prepared and enabled which
is wrong.

Disable the core clock on the iface clock failure path to keep clock
prepare/enable count in balance.

Fixes: 0d5dc5818191 ("soc: qcom: ice: Allow explicit votes on 'iface' clock for ICE")
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/soc/qcom/ice.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index f9ac45505908..65114fd76f77 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -324,6 +324,7 @@ int qcom_ice_resume(struct qcom_ice *ice)
 	err = clk_prepare_enable(ice->iface_clk);
 	if (err) {
 		dev_err(dev, "Failed to enable iface clock: %d\n", err);
+		clk_disable_unprepare(ice->core_clk);
 		return err;
 	}
 	qcom_ice_hwkm_init(ice);

-- 
2.34.1

