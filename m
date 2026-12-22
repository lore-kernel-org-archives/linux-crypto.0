Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797912151;
	b=RII4dZpsRlcGNdXLqEzOZ6rWQliTAC8HAfagvUk7tnHJJ2flXvRuxZubjxiYLOcZE1Jf
	 s2fGPszHvLYDJfL0KRHiiEJwDZPxzK1km1fZqdr2wNEmj2Sj7EjtKT0czseClkokD47C3
	 40xuHw0FmqATgxHp/J+j7y8AmHtsfIoL6MtzVqwQRGX3385mfFXPgmgfMJU02et/duOCv
	 xqUkxgJexTnqAVIW3HuQKXROq36adYWh+H6zDNjI5g/AR/DwN5Bh17yq+RkBUrhU4E3kc
	 Hd4qgejP4ZYB1EyOUWtp0TaoIG0ytO1T+Jv9agqzw95al4Uw080/WMzeCHwnrFwyBVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797912151;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=iXc4N+DAkKRdj18HI8ocjyBzdkPazpBVwpZFLkOg3XE=;
	b=j2e6pqiKK54K3LI3rUOo26Ue41UnclP1MWNx4274/tZf+8l1NOD8o4MFvMH/Tt+FMfkR
	 ev9y4ujpJm8VZy+jwIyx7Unq0XfiA7PTnqHQ2vHr6C26kqsgPks8wDndwaHLqaj/T6zRl
	 K6Qq8qxF9NziUSWKqmwW9Y9sDjfO36dlopejny+wq+/tN490ufNKEtRZOedIpPjJiTqbT
	 wyKnil4cvmpmtpf2lP9lPR2IYJL5M9jxDerWFPBOuqr15b9vLa4OrCcE7laFCQGkpEPMl
	 e2Zd+DkUcB59VhxcSBNDIDhovxROdjUTU4R6M6VcvOMg+T1+mVbMEVzZswPIUuXUKrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=Rec21Ksx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D49606A69A;
	Tue, 22 Dec 2026 04:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93D49606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=Rec21Ksx
ARC-Seal: i=1; a=rsa-sha256; t=1797911899; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=F7V8kaO1h1yFdC/07fZYS8FZVaTihkqseLWQ02wQmbW1F/1VHes6DBxZcAZlPUekR+AzMMG96QStctEct0tERCWPBErwCeWijQenCoj3UUQzf+zL5vT44cVsKQ4FlQ0GwH5Tc7Hv/UcJyjRuHVyisWTjrSVWxSOwubAQW5dMQ7M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797911899; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=iXc4N+DAkKRdj18HI8ocjyBzdkPazpBVwpZFLkOg3XE=; 
	b=NNSGkBsJzTdk84jsPEJ7OlxRuRZ0/IEai8FqKNmLSrCIcORN+rCqW9r0KebKYl71u33Q+rtOxnGm4XZqsoNn80aYfgHHb9IbXGludGy9mkYX4eSXP3BQTZy5LXP2grtSgmHsFWCmwwRH1vD87QLmDb5BkYPuF3thihn8BrhA59U=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=Rec21Ksxf9mycqRYgYFSTuojIfUCpJkv6vLi7VBaX+U+7q2cIG7vGv2C9PXOLnUvrS+8aAn+ZJtxYyvms6TRRI+xnzqOfIftfpmZOCDChlAmXE8pEYMxKE2Dr9+iXXqLy0OFYkZt5Kspxjnxm2RDg5ZMMkODuo73ZGdgyUz1smw=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=iXc4N+DAkKRdj18HI8ocjyBzdkPazpBVwpZFLkOg3XE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797911898473658.5362331844951;
	Tue, 22 Dec 2026 09:28:18 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Tue, 22 Dec 2026 03:58:01 +0000
Subject: [PATCH v4 01/21] soc: qcom: socinfo: Add SoC ID for SM7550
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
Message-Id: <20261222-sm7550-soc-id-v1-v4-1-69333fbc3230@inferno0230.in>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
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
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Andrei-Lucian Bogza <andreilucianbogza@gmail.com>, 
 Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Add SoC ID for Qualcomm SM7550 which represents the Camano platform.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro
Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 drivers/soc/qcom/socinfo.c       | 1 +
 include/linux/soc/qcom/socinfo.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/soc/qcom/socinfo.c b/drivers/soc/qcom/socinfo.c
index f3c689905d65..e2c276d7f101 100644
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
index d1dbf2bf4ba9..101b2da9b1d8 100644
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

