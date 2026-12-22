Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797911975;
	b=jbpJ4q/+3nSUEmnN0CEkWmYOBgMbMyYaDKTZt9XQCasaZcwU0whlsyPXvTtWGXU3gacj
	 GocBqE3jZhjUCta2y045f6FZPYNYbXU8+B3FN+BGjtPbsnNzQXgF6djPASY9bS850ChoF
	 Sv9eDSc8LmPPGEfovDc4lyzp77et1Y6Y+ZDsPsXBZldKDMBoInIseP3uf/a9pTvJKB4Xe
	 sMQKK9HbZ6OAZ59GybhNYIiM3RAe57dltLS8vY5QEbRCFheW/dQ+wghjQS2r42zcABQbk
	 gHw4GRkVT7coo+KRqHc9+jAT0Dd5vFwP7Dk0mc4ga2JphOn0Yi+e0wGcjhtYPIFz5Qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911975;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=WN8AovBhAYAqR2GOxzyCXPKNEZDhBWgMdOXV/juRcII=;
	b=SGogOJn8P1JxCykCTvxBLJjud1B+DIXx+M8haPPZLDQMf+FLJ2wfqnoO6stEMbMCiPVT
	 4Dop76FRdkrBkSRy3mCPbXaKjIgAoePP8AuD7oG6U/AnfS/FG1x5TZla+K5FLu4/vNPIL
	 P/xL1zLl8DwTr1o33htQVLs9RPgOrM+4OaNqqEZpPPWW5eHcEwCgNwbpa7XW1b0MS4LTy
	 qGBanhqbVKebGnfoWYXrMO6+k6ypXEqx2kEh14tAOEWOoP0cGzw+BrDB8ZXV6gzI740bP
	 Ia8b/yhzpCYgfn0QGBVUlDqtUAp+yyub7DNpVjxzYvKNdnQWpUyIW0h2oHzQLXGl1nA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=HuLEmqwx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E21606A33A;
	Tue, 22 Dec 2026 03:59:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54E21606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=HuLEmqwx
ARC-Seal: i=1; a=rsa-sha256; t=1797911907; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=WA6NcgyUk1BoKtoNh3nQFk3uQ8PJvaaA3E/wTVKup3B9fxPBj2gZm8m7AVnQRKOrQGOzZe1rvC53+AVbkvli87TrWG7c44FVWgFrnzJ6QcqH8RryT0Bc+6/GDwewwmNWH37ufvy20NMQugBR/0gvXpSnpu1cevFavrk+ynbi5TI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797911907; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=WN8AovBhAYAqR2GOxzyCXPKNEZDhBWgMdOXV/juRcII=; 
	b=FPspW44EGy3z09kgreZHxsRgth8BzS0weZxdI7buhXZfCLfFTMP/ClGB6mHKu5h4yF3SqviSsasX236I0C0KMYXIYlTuO9oBhrR/UECeskhlfsYY1hSGK1ZGY37XP4Pavi9ScGggGbeQc++vFs/rgi+GxynHuH6DHjmBQWTSuy0=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=HuLEmqwxJKKDPq76dn+2+9gMYtHTT8h/QR5tol2QpDSv+klxUdtWKrHUdpyDP3QT6mXaf7bEm9FL6/4yKbKugmfjF1jxyKTgViSEsb/trtMrApplSU5v+rSmcMFYlDzOfU6hySGOEYYDFq9GtjbKuU1/b8Z6Hmnv0yXSYL+A1Qw=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=WN8AovBhAYAqR2GOxzyCXPKNEZDhBWgMdOXV/juRcII=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797911905746306.9895378600497;
	Tue, 22 Dec 2026 09:28:25 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Tue, 22 Dec 2026 03:58:05 +0000
Subject: [PATCH v4 05/21] dt-bindings: qcom,pdc: document the Camano Power
 Domain Controller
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
Message-Id: <20261222-sm7550-soc-id-v1-v4-5-69333fbc3230@inferno0230.in>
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

Document the Power Domain Controller on the Camano SoC.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
index 8401d3b48e0f..95a01d37962b 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
@@ -26,6 +26,7 @@ properties:
   compatible:
     items:
       - enum:
+          - qcom,camano-pdc
           - qcom,eliza-pdc
           - qcom,glymur-pdc
           - qcom,hawi-pdc

-- 
2.56.1

