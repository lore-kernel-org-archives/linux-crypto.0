Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797911973;
	b=dHeWJy8lwawXHxtYvWi3kehQOz8qyBgdxq3UIXBR+4S5BbIka5EXghVqqunz45/SzFgZ
	 g4iunBzSG1tqE20eEnbSYZZOKLNLZg+dGXFlj/2go6K+mLIi4NWE3kdWpQ14PLqp7h19+
	 V3mMAqALrOp4CbPmkyNEau/ahvEZB0bRKdaQoLFamxPhlhtsVL0Yk14kDtUgDpHqOlq9o
	 rcbpp97V2MyS3crVqKBzie8E++RpDlPGNbUi4WXJEhmUZUK0CQJkQN+lK0mM2Miu6aR7d
	 mYvu2AKmjRCbo+ZwBoQFdKcqfGUY9uLgll+XUSTri6kUPlVnTYDw5BwYbP5S7e8mqtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911973;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=nDIZlZPfqCAQdhzjL+JRI7Ih1tLLeY5YOnVa/f95hQQ=;
	b=5tBr0ENyd8xy7of857ujzUcn/X0JPGbNGnrLN84YDRFexPEOBDjXWqskPJciIQqNduJk
	 h7ZuP7xXRjZ4eE0paRU1xaB9HOc5ZklYzl9IxWq4qyr8BBogabttCEKbJXlOjXx76mblW
	 ii1j2QzPsRMDAK+URJi79J6ZOgJ6Q17/U8SjfQZz71O9fnqQhr/7JsOkwkkYK4Q8ip4LI
	 7L6VTp3tPzoK0JNcUL872HJmfPN10oAbkvcq7NDHkwHMeLzdN2A8amh0BTlul1HzDz15h
	 Uo9YARm1cmLdKI+TE6BH3vcwZTbCqFKKhtvb19HxR6a3hSr7Le6UDMXisucjHQwK0wQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=FGl81pL3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED28D606A339;
	Tue, 22 Dec 2026 03:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED28D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=FGl81pL3
ARC-Seal: i=1; a=rsa-sha256; t=1797911915; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=HyISXfRUm1ZoCZAcPbldLul/n30h6dpgjSGDoLbuWiWk9AnnfgvYAcUgP8lcwQQZRlix+ha7bXMIIeAMIrm67N5dqv3ZRus6QZyfbSOEox7gh8prFlzNM9XwS0YsF6O3SfibVQVazh6iw2N5+hdD1/f4rIOQgApSezvFk6WA6DA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797911915; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=nDIZlZPfqCAQdhzjL+JRI7Ih1tLLeY5YOnVa/f95hQQ=; 
	b=AqW7xu5d30mUJHlNR8QuHH4FJQ/YPeuH1WEkxRdC21FS0Z0wVgfvPiS3F1YTyhlyt4V6CdIevIbWbkDbYGCsMP7nmOR1lUFPdIc5m37DwDC/+oWtDFpE+fohkPsqbJnI64YILwHONHL59Vb+wBUDo4YsGBh/OZbWZ6ui+6z8FuQ=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=FGl81pL3IA0j9B+8+p4JBiWzS0jSSrd9WWTtFLcBwE9xVKtqdoD33UCpZ5v4qv6DMQYI8D7rQxGmN3SQVe/FtKMobWrdKD7ydu/fRFUl0yXynA6Uo6NfC4RX3cx0XqZ/wyaHXEozBLPruACJyBJtPUlXmRaSvjTP1fxUpeytS3k=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=nDIZlZPfqCAQdhzjL+JRI7Ih1tLLeY5YOnVa/f95hQQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797911912931917.926050014416;
	Tue, 22 Dec 2026 09:28:32 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Tue, 22 Dec 2026 03:58:09 +0000
Subject: [PATCH v4 09/21] dt-bindings: crypto: qcom,prng: document Camano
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
Message-Id: <20261222-sm7550-soc-id-v1-v4-9-69333fbc3230@inferno0230.in>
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

