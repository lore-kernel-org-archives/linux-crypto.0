Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797596795;
	b=EfPe79/5svLFxeQmnIhjL2N/2YTcDjrKzD/921HnuHwJOxjWJUegQfxdIlNcwNI7LsK4
	 N9WWPw08rwK0fXkvgTiwsNektI4mah7A4OrYbZdBfXzP0hgq/8+7mGvaZNJKO7R4Qg5Qe
	 i9djPzMLbTmBgaSKTdAczb5kMNyLUo4uTFAslaL4ebosjC2EgIGsrFnJG9W1GYKpDpgrl
	 W2zB6b5G1iBcaGQVKAlLEhKiU2is1q636jF7k2RFey2bIcj671H6u4X6iPsRJ+gOIm2v0
	 rsWhEBUVsWdIKr+p/Cnp50CrSl4nn9Pe8RynGQ2mpIQum6YUykKSWqhVp+JnpYmfwRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596795;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=nDIZlZPfqCAQdhzjL+JRI7Ih1tLLeY5YOnVa/f95hQQ=;
	b=p0sCGY73AnjEYwyaZxNzuXTFX2BbV8jOVcvRyZZui8DIgNDPZm33L7pEkScrm5Z9kQ16
	 1rhor+OQb9wbj9TP/C9CsvGWBWqJ0AORHVzaCaQabSka6Ob+Yn6SQb98O0h+/jrn6Chxc
	 bDTDI7YpgxPIcgZsidKPKKxlvKw7TSy4+cD7eaZ4xd1zeOfeD5tGRDCtTMNWVlk2jSkuw
	 NCpLsnhLsmPlW9D2ufFcSqM6cxfT3vT9SMqd5Gm6jJfPJh5Jj+PCST6/HshHuthB1T7NO
	 iUvho1249eQCYRexGQ2QzJmeiBl9UKtR6LjS5amyIMYmN+YYlR5I10vqRSmPIyDF1Ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=YrMjaQc3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F13606BF0D;
	Fri, 18 Dec 2026 12:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9F13606BF0D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=YrMjaQc3
ARC-Seal: i=1; a=rsa-sha256; t=1797596732; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=PAV/atgZi7Jkkg1ksEaVwScQ+HyqGIK8P1g1/TASgK6nRacoTojweAxsfNWt4ONMTc2R4iFKFLDUzH8b8fOdX78Z5vKeRnTKnGkD28WrYuJ5dvdlB/McYz06nl+KOWUtKagMpWO/CO/bduLAhPe8PbvMRfqUzNxou6frsrYsgq8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797596732; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=nDIZlZPfqCAQdhzjL+JRI7Ih1tLLeY5YOnVa/f95hQQ=; 
	b=MjIudSVOBKzhb+fI1PvAwVugP8DLk15RBsIOmfnOMdyaqGi/yei9NXHZ2GzNXCDu2M5QukGyW5cWL8hDIvq4W6YJbdFjkkz/IMV0SDyw8AWPK3mryruCM6a37EDlc9th/0M46UDIL6mbEgKpQozfwoMaB3o/CifOkEKfAr1zLaY=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=YrMjaQc3E+pzFNLwhz5KFLnxOEvsjsnO9VPfLaUl329ctSp0mm+9IOQaRwpPnXmRUhdWljkULnlzhJyWpe5CNLBb17952M+d4fkOeUKW+11ShNYyykAhhSEO/kcmHu66nA7lqLg+RpT2aXz3psyePGZbAMV2E9BxeNFwr1WFGZE=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=nDIZlZPfqCAQdhzjL+JRI7Ih1tLLeY5YOnVa/f95hQQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797596731017451.58796066885463;
	Fri, 18 Dec 2026 17:55:31 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Fri, 18 Dec 2026 12:25:07 +0000
Subject: [PATCH v3 10/23] dt-bindings: crypto: qcom,prng: document Camano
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
Message-Id: <20261218-sm7550-soc-id-v1-v3-10-33971f121835@inferno0230.in>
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
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document Camano SoC compatible for the True Random Number Generator.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/crypto/qcom,prng.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/crypto/qcom,prng.yaml b/Documentation/devicetree/bindings/crypto/qcom,prng.yaml
index de323969fe64..40172000ee0e 100644
--- a/Documentation/devicetree/bindings/crypto/qcom,prng.yaml
+++ b/Documentation/devicetree/bindings/crypto/qcom,prng.yaml
@@ -17,6 +17,7 @@ properties:
           - qcom,prng-ee  # 8996 and later using EE
       - items:
           - enum:
+              - qcom,camano-trng
               - qcom,glymur-trng
               - qcom,hawi-trng
               - qcom,ipq5332-trng

-- 
2.56.1

