Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797911976;
	b=s7CHv/SnQjoHeKZHGh6m04GiMOJY9pmZ/2R4xla2eRksOVeLxN0EzSOuAoa+26l05ebE
	 FqOK40UbESUct3lweaH8Y+6y7ueRRhpTur64/kY8jte8kNw5imF9jy/kzzi7QGnahVjZI
	 +30gdh2vwRVSbqRM7s7rDljVkG3Qxt7IHHpN87Vz2AwubkN7GSRGoICmZrGVZa5/k09QG
	 L8gZFMwKmALLMbwqzhO71SjSWigZcRpB+LbjIVmF/PEyLn/00EAkGx2hnZ7t1ZywOAPsW
	 crOllZklRkrGrPIEMTeiKTMiOZc5BPcIHmmx2rH8S/1op0qrtddy/uWCpw6IeLJ4aUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911976;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=mxGduQDwlMNaOvdxIJt5xDmX3nGcB63fXgHSLsDivpo=;
	b=ZOLBog2IovQUyLBKKqXQgiMs1/5SwPYwDxQSiWWdJyRG0hbVshNOJv9I0z1NfYZmTora
	 fSt0jVDzUIL4RIFBRxJsO/0k2U15HrFuXGysH+wPWWYBVCGMCG9yyKWzPgZ22LrPZ6nt8
	 uL5YoNURblA6hJAPt10uVG+3eMSKHqpGxIYJiYiBguGbTQx9m9DUc+TJEYjIFYBrvBWu/
	 Oh8BVcsNuotwpAVbPuORN0jdvEb7EJTivPl0TzrCmxyNcwpg4MNi9z0Vh19WSfmqap5pe
	 e4mbBHktL89luECcpfOAi3WABJiyAC9E11ZIZitTRJOFmd7IzB5zMcQ+YcSePTN5YRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=XrPXsYlX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E400606A334;
	Tue, 22 Dec 2026 03:59:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E400606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=XrPXsYlX
ARC-Seal: i=1; a=rsa-sha256; t=1797911915; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=B3pv+p/9T7+RvDnSsUtF9Biw8LcTpUXxmoQ0cvmI+yUlfVIwcRE6XdMgV8gT6SbZASu/3k+afMADN99JwRBNNhH+bjvDAlung59GoYxH0RVH6f08ghm7N+tPQw/8uYPxoxlfop3Vss3199BJajPkbKoEGZd3ZK0i618QtPvnEVs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797911915; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=mxGduQDwlMNaOvdxIJt5xDmX3nGcB63fXgHSLsDivpo=; 
	b=TKq8MTUFc+yIrq5W2S83XjuicPdx0ATqCW1O1r64DQsrVvg9W5/RCMeydB7ljNHd9w5QdXMg8PoJUDTePvRyHeCk4IuFudgRpxSdsqhHva0y0nS0Rfm/rs0i8JLFuxhLmHtEkRVEwdcm8GVffqYoYnPkdygSBLAYmpM8j8vyb2U=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=XrPXsYlXXSdD2Kuxvqw1lW/Z+Gy9GY7OaNWbXONPN2+vfOdSIihwThZQcfLCkkTqFaC8q5cxqUwM7TmoD0om5Q2/FtTksfa6FuTlQfcDNXU4hkEaV59ozgMLvPYGnhPatpQDXmKnN2VNkyvpGTPrdKU3hA9M/0vzqrxN6n0VC0U=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=mxGduQDwlMNaOvdxIJt5xDmX3nGcB63fXgHSLsDivpo=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797911914707230.5510488937415;
	Tue, 22 Dec 2026 09:28:34 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Tue, 22 Dec 2026 03:58:10 +0000
Subject: [PATCH v4 10/21] dt-bindings: firmware: qcom,scm: document Camano
 SCM Firmware Interface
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
Message-Id: <20261222-sm7550-soc-id-v1-v4-10-69333fbc3230@inferno0230.in>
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
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document the SCM Firmware Interface on the Camano SoC.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/firmware/qcom,scm.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
index c77210732802..13a3da66a7af 100644
--- a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
+++ b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
@@ -23,6 +23,7 @@ properties:
       - enum:
           - qcom,scm-apq8064
           - qcom,scm-apq8084
+          - qcom,scm-camano
           - qcom,scm-eliza
           - qcom,scm-glymur
           - qcom,scm-halliday
@@ -226,6 +227,7 @@ allOf:
           compatible:
             contains:
               enum:
+                - qcom,scm-camano
                 - qcom,scm-eliza
                 - qcom,scm-halliday
                 - qcom,scm-hawi

-- 
2.56.1

