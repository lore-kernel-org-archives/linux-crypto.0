Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797596821;
	b=vJZ47WrZmIMb0vH5vRAicHS8xXmDuQiZH9u1yKwCz9OKjpbbRwoR3z+inVFqgRzvEJaJ
	 I+ekz24X12VXOMubC4S2bbL7+yTi705MvH1yygP6MTvuUpdWk5AaF6CzIcvx2TC6XjPA5
	 tNgfG64f4ANXJrmPRhucdGDFA3LN7qM3TAo5mlDkXWgXbSrpW7S+ABn2kc9bqHaAzuaR0
	 MKmAkxsJdvu1MqTx1V+1x2nZjsuyUfepAPf/Wt/eQ5jQ6HXu5o9gDjZgQocftHlcYwuNe
	 YFH8guj+nqEPI/7DyDupsITAVRhk0kebstn9EZj9f/4c3NvYTmmF1hq3o92yroXKJSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596821;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=b9GJ/bvW4oP/oMaddRI9CDZjD2V7UdbMsCEkpmmdtq0=;
	b=0QV9hWcp9YOrjl3rWDhK3kHnNrUFevCrX0L7/WGvPcgZ2rtVPpWHW624HlrgiPr+T/nm
	 dHiXbBTgnARmQk9AMdwLQtNYcU4W3k5WHTl9L/DQ1s160pmjsgDpMfK8r4h+kB8hnsFJV
	 YvqLW7cRrX1yPbyorWO7P9zR59NNjZmTse+NHmYAAiYxeVe2D/APmCcDkbqj3D6boObPj
	 IWLRbA+cAnnJhNzYN4LOJ4aG+j4yIw1k2y9bnsN6iYFm06zh+tqd9Li948J2dau1cz0yA
	 WRGohcPmtlb/Sn1HYY9BZ8MR9gUeRouNSosOhO8Luq34MW2PZb+b+FG59RjD7a2dtqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=CJO7C0Nc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.52
Received: from sender-of-o52.zoho.in (sender-of-o52.zoho.in [103.117.158.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F3A606C97A;
	Fri, 18 Dec 2026 12:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78F3A606C97A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=CJO7C0Nc
ARC-Seal: i=1; a=rsa-sha256; t=1797596750; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=c4lNQev72yG7Yc2yMV2Py+zCh8ui1vkzl1EzSHnp4vDE8mGR04rTyPyeO+I862Z+zVegZyf/tvGbhGuxR9mROn6KOq4c3D1ANXXBUlce5b/Fo0u92qidPPrH9UNOa7xZELMdVnwhV7FkIQ8BVEwIq64rF4bbKuY3MRqCUmP8CZQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797596750; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=b9GJ/bvW4oP/oMaddRI9CDZjD2V7UdbMsCEkpmmdtq0=; 
	b=Hxu200HBUoTPh3TYhmQfv/C8BZs5io2C0i1LB0L4g9GrwnCqHo9GeA5i8fLnOEFQxkUi2747JUSZxAUdMGxXt2LkAMyC+BO6HdQkzY3lCNflz5xOt78Dva+iXWdTTPxn9uJUavk2ABnCXt1QdYNJRADPdB0D+fJXaXWjvgyhrrw=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=CJO7C0NcbdbMdX1Dbjhl3QqveABLSYnIu2mIh9nCrikw5JU6j+MfotTx6DcF8a3jbq9Cqn6M/q5UKDry6Pe5S6DtbKyJTmVB6nVnCtQhqzQipg//jab8XzfzXgTmH8XQelXsyR42kyhs5kwQWiq5XW3g3myKcxbRPaz6hHhGWg8=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=b9GJ/bvW4oP/oMaddRI9CDZjD2V7UdbMsCEkpmmdtq0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797596747880712.3132272775202;
	Fri, 18 Dec 2026 17:55:47 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Fri, 18 Dec 2026 12:25:17 +0000
Subject: [PATCH v3 20/23] dt-bindings: mmc: sdhci-msm: document the Camano
 SDHCI Controller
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
Message-Id: <20261218-sm7550-soc-id-v1-v3-20-33971f121835@inferno0230.in>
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
 Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document the SDHCI Controller on the Camano SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml b/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
index cc43a3ea1d41..5baa24b976e2 100644
--- a/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
+++ b/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
@@ -38,6 +38,7 @@ properties:
           - const: qcom,sdhci-msm-v4 # for sdcc versions less than 5.0
       - items:
           - enum:
+              - qcom,camano-sdhci
               - qcom,eliza-sdhci
               - qcom,glymur-sdhci
               - qcom,hawi-sdhci

-- 
2.56.1

