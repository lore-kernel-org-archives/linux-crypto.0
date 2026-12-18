Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797596786;
	b=WoleI4VEHgbSc9UAsUaQ98vdbQI1av+0MnigBRelYvXGegpoNc40gleYCGCEcbhu2GqH
	 8V+PltYIWL4mRUcbF2PuikpjpmEVaCWfaPTTq/NEHqaG6HAPkGRwlEgh0RETUHiWy2dL5
	 j4vlsk2OytHELCpRR6p+Lluc9Is52XpDgAtOO8eC9UUGQ4HkCsTNRUV1EkbPsiET9JE4H
	 CsBkgj0NrUI7Kl8Rys1x/gQunHFUcQinzLwTr95mvCxxHEJWuWXSaY8/J84f/jaexwNv3
	 5iwkTVOr20Bqj+bIMO8ay0togSOv/JtMcXk8dquD2elzNqOilqgJuwp9V/P1PnT6+Zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596786;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=nbaYO6BhKIhWuGNer5FBXD655UmwT/tqsIwu0gTe244=;
	b=Uq31PrdXnv4JqXeGFnjar3Oi2w3U1F5SkMcFxZkXuWDDVw1GIlSGfTpBwR+nLICQZuEH
	 gU2HIt1z0IKSAee5OeEjUAGOtw/HmMjEonzBjW8X3CfuGiE0tc4DL/dnX6mOfZaI0ZOX5
	 7U1Q8t7dDw0igbFJ6Pp8enST+rjMdaLIFlqcE/0EBu8Ux6D/xWbVDKCGzGwqiPWO53jb1
	 x14vhCwJEy3gS5KmvYVYaUB3cgNioKeBS4O7K+KyTT60WdV9NZXozs+HFj9tE+hzvrxwx
	 mwarOdoFmUoMn/KnJKH4Qv16uCkEALQ9oECPrGbwQgpI6tAdyLZv2rgW9WTSBWKUMbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=GWlKfVi5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C554A606B899;
	Fri, 18 Dec 2026 12:26:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C554A606B899
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=GWlKfVi5
ARC-Seal: i=1; a=rsa-sha256; t=1797596718; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=agHSWAADh5IWBZOgFbF1GwN5NLPbcYNA3Nxhq+lrp0bGX9bOG/7Mqxg8lwCY4+PtuOcHAiuEP5rjrWPVteW9laB+xb/e84/pN912q8em0d/QkwakmD9H1cgwMohhdAmAzRocUY/1EEQ/mn3xOByLY9vUkdr5ZR91TMv4k/9WMmI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797596718; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=nbaYO6BhKIhWuGNer5FBXD655UmwT/tqsIwu0gTe244=; 
	b=VLf0U8hSczo6P2btNVDGNT4yhD8mgZ9w3iPHYSUmFhdhQA9yrY7zmGYR5/csFRh7oul7vviF3qodjM8VGTfj+kzFCsbq3CwRgMP8CoGRq9p+AdAbhA28N3uj6h/iHXjADWfmRqR1ep8hP5/CZXOGRxuYtmO9VbxPIri8D8tnxtg=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=GWlKfVi5dvbYmRJx5DMX1BLkJaWRo7RU+YoQCG/yonDJfX1Pcg9mbcAw4HiZRLxOhFJUJM/C4NiVZBMwvkVeJZirjQZljR6S7elN2/VaJvqazyQ4o1opS8TtH4kSnHe2roWwPXalf1Ghruyl7kaoE17p/0AwFZ/yy9OT0TCgzkc=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=nbaYO6BhKIhWuGNer5FBXD655UmwT/tqsIwu0gTe244=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797596715932487.35005182387704;
	Fri, 18 Dec 2026 17:55:15 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Fri, 18 Dec 2026 12:24:58 +0000
Subject: [PATCH v3 01/23] soc: qcom: socinfo: Add SoC ID for SM7550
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
Message-Id: <20261218-sm7550-soc-id-v1-v3-1-33971f121835@inferno0230.in>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Jassi Brar <jassisinghbrar@gmail.com>, 
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org, 
 linux-usb@vger.kernel.org, dmaengine@vger.kernel.org, 
 linux-mmc@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Abel Vesa <abel.vesa@oss.qualcomm.com>, 
 Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Add SoC ID for Qualcomm SM7550 which represents the Camano platform.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 drivers/soc/qcom/socinfo.c       | 1 +
 include/linux/soc/qcom/socinfo.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/soc/qcom/socinfo.c b/drivers/soc/qcom/socinfo.c
index 1b18f3d7c061..ebf24390958c 100644
--- a/drivers/soc/qcom/socinfo.c
+++ b/drivers/soc/qcom/socinfo.c
@@ -548,6 +548,7 @@ static const struct soc_id soc_id[] = {
 	{ qcom_board_id(IPQ5302) },
 	{ qcom_board_id(QCS8550) },
 	{ qcom_board_id(QCM8550) },
+	{ qcom_board_id(SM7550) },
 	{ qcom_board_id(SM8750)  },
 	{ qcom_board_id(IPQ5300) },
 	{ qcom_board_id(SM7635) },
diff --git a/include/linux/soc/qcom/socinfo.h b/include/linux/soc/qcom/socinfo.h
index 1241a26008b6..93d64c2bb8c8 100644
--- a/include/linux/soc/qcom/socinfo.h
+++ b/include/linux/soc/qcom/socinfo.h
@@ -165,6 +165,7 @@ enum qcom_socinfo_feature_code {
 #define QCOM_ID_IPQ5302			595
 #define QCOM_ID_QCS8550			603
 #define QCOM_ID_QCM8550			604
+#define QCOM_ID_SM7550			608
 #define QCOM_ID_SM8750			618
 #define QCOM_ID_IPQ5300			624
 #define QCOM_ID_SM7635			636

-- 
2.56.1

