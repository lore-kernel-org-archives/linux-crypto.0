Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797596786;
	b=071kSl3onc/5XsC6UgjpleZi0cC8FOdCJQgWtfjRkP1T5e5KgWAsw/Ca0BbIPZg9SNQ5
	 Xqt5gYrIh1QDNzjMfKPHGdMN97HW2JJt8QHFWu/ZzsCfcrUH0K9VnpJpu0CPT29+Oltlb
	 MHuDSv6Q8kQNZa6BDxJEgayOGXGoaTmXqW/LVnyLZlopOQx5rERVrEPqWyGKAiryOgEN2
	 GAEsWawAXyWZmQybKsjyOrJfdwh8toFswIJy5+GngiKW2dRMFEA7GjzHPB1N+8qaCuC+2
	 VI/BF/SiQH4TgLBbVE0rXWF4HLIvzcaelBCgaRgT4/mS9P0TpEeS0/LYZC5EDCWbD1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596786;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=gzxgsXWzx3bw8jl5tnijBA0frwrat2CXAW1gUYxaQGU=;
	b=QWdqDZLfbqUTHOgQdDWX/TMuuwwPkJvrdg2pdZnpPrSvpov5KHPAobmTKus2QazpcyDJ
	 UyERSLuTK5YBJyU8NPcCO6n5H4gw8GalcU5FcLqa0LGpOWtjxOJZKOyj5KWmVDWsBkVmh
	 SAcb7W6uhL4u8Kj2WvgL7n1yOB7srohkOJE1zLh4TM/xBfkmR7lVlymfPC5SAk+ORd5+Z
	 nvvWdsyh0iaYxEK+NFv1ru+RdXl8hhCctVpa5VQ38rHkGxz1UnmqVFna50nMPzFrgiHig
	 +DSLVdu6TqioISkTD1US8K7bfZvqIDEl3bagOmJY65pCESIwQ8COzIDEkxPuAnBgBbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=eEUgNuX0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.52
Received: from sender-of-o52.zoho.in (sender-of-o52.zoho.in [103.117.158.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C7E0606A698;
	Fri, 18 Dec 2026 12:26:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C7E0606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=eEUgNuX0
ARC-Seal: i=1; a=rsa-sha256; t=1797596720; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=IVdOGAVaMXSIJx/Ivl4kmUMm2SypVQ5+7mNitcMYgTAec5xnXpfn3T9sqIktJMB7US4TDCiX+HHIWxYEuk6mHJy65k8PQrqAdtOYUm5JGansQtUfzMDp1thlUwBBWg+BWrnLj2HCxuNnorIh8nsz7ZGC6bW1kb2XYnlHZZEZOU0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797596720; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=gzxgsXWzx3bw8jl5tnijBA0frwrat2CXAW1gUYxaQGU=; 
	b=PXT7pkFISHpiBZ6eT+g+LmFidCMJmvLhHuYc8qXwmVQMu5hX/FQSEDAMU19ublqtRAZEFk2sr4Ho3Xn5qBPn2SGnOMXBTpZS06jGixrOi5DHWwK0ObvsF7Z+Gb8sD0Qhd6gJSTWUKFMJKJkxf7182Pwas9U1RlARr+gjtUeo3Ho=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=eEUgNuX048cV57g7r7gthHT1baSfkyytcFmPYTfxV/kV+L5u9SkmRmGKggw1KEIgsPZG4F1+XOyl9TTMwCM3vetp1KCDvxfM+wcsm3829g00kgScjod8qUZkaVodFIR8TjRl99pV3hAln7xvvP7vWplbmZo0umx7Fe/KSx8l1EU=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=gzxgsXWzx3bw8jl5tnijBA0frwrat2CXAW1gUYxaQGU=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797596717599737.7040599444375;
	Fri, 18 Dec 2026 17:55:17 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Fri, 18 Dec 2026 12:24:59 +0000
Subject: [PATCH v3 02/23] soc: qcom: pd-mapper: Add support for Camano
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
Message-Id: <20261218-sm7550-soc-id-v1-v3-2-33971f121835@inferno0230.in>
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
 linux-mmc@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>, 
 Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Add support for the Qualcomm Camano SoC to the protection domain mapper.

It has the same exact protection domain configuration as SM8550 SoC,
so reuse that.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 drivers/soc/qcom/qcom_pd_mapper.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
index 9e2e7c8cf943..b8027c92ddc1 100644
--- a/drivers/soc/qcom/qcom_pd_mapper.c
+++ b/drivers/soc/qcom/qcom_pd_mapper.c
@@ -650,6 +650,7 @@ static const struct of_device_id qcom_pdm_domains[] __maybe_unused = {
 	{ .compatible = "qcom,apq8084", .data = NULL, },
 	{ .compatible = "qcom,eliza", .data = sm8550_domains, },
 	{ .compatible = "qcom,apq8096", .data = msm8996_domains, },
+	{ .compatible = "qcom,camano", .data = sm8550_domains, },
 	{ .compatible = "qcom,glymur", .data = glymur_domains, },
 	{ .compatible = "qcom,hawi", .data = kaanapali_domains, },
 	{ .compatible = "qcom,kaanapali", .data = kaanapali_domains, },

-- 
2.56.1

