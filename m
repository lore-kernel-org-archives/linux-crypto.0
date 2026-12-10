Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912480;
	b=z304NcZDsUUkjkpWoNP3kMuCCWoKiHH40ZGHFHu3teMfQjUm8n7PwQE/6oyxsMrDe0A/
	 g6v5RwYDxHR2nZzDiXvFh9A270q7pYe0wJFLOYXH7k7eKw/NBRQ3vKW2JQ+6jcaJ62xrC
	 hAABpCPQsqn0S7WzHP6QDuDFaLgPxPoTkkGHoQJ4EWHb1U0JbBpPWHw/Wr67O+MZeZA2T
	 U1CNtyzNpHs/XX6LhegiAk38h9dNdZyo8XzHMyCpO61wqZemuP6oCnzd8bhx0lccZKvgW
	 HLFe28T7y/BUvfwjXuno0jg9P1S0PMXkJW4EaPMBSSvgFUZWcshBV2B2cDOK6h1lAXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=NICokERb9gzSMGVq7k8tAJ1/zfPc/1eYAgiUPKei98A=;
	b=Qbl9L8HAIaqIkzrQRdVA2kI5Xt6n9n7UQpbzAUnpnjXp6jN5MLonY+25WeK9hcpMVxWT
	 m0e2xRjraVQgo8RMmIVd33t9BoQuY0RH0fAYuBdpZ1TrpIMGEximquFV4/ctXFj6iCQ9Y
	 b+KpW9J78vfCaVGbzfXq9MilfyPgKhwQYTg1L8ygFVYeZhfEPNbYCczBcUgjN4oRdUgPO
	 Pkvpz59FkIdngQqY0LBnXfCswJFd0Q3sMvjEZdV22a6trRjponmy9gJL2TA24ZclT9jEj
	 q6KQRLNcqaVjEarDoFwQ/M1y7T7PLj0YG51M1OEBxVNpxJwxVITTnC4pUnc0jTXOqGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEeiUApE;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1383606A329
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 14:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1383606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEeiUApE
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so9573555e9.1
        for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 06:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912478; x=1797517278; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NICokERb9gzSMGVq7k8tAJ1/zfPc/1eYAgiUPKei98A=;
        b=hEeiUApEoUafHMPDVbz6nwsq4lXVKy4tMuoQ7tDW/oenuIQWETqWeTmWoau/LjTt0b
         wd/wq+MEWvViEAgFl4K80mHyKM7fdOLYJO9gWdm05UR7ILePSeA1zh8KpxSHNYymb1Zt
         MoCT+uBCl0lSKXtWpyWhpOyo5HjX1JB4vH3h+AufsGReO9dRIETyU70nb8Vq819s/lcw
         ECTAahFAQjUfKjolsZGLsZDeAohHGkFbESJ9y+/V2uqqo3zjIm4FCKcV0ng6hKISVyS3
         YtvnWHQALtiIftwkuKUnMwVAXolyUp4WaH1Rv8EKoUYGH5tMhCQLR8xuRzlKjjI4WiBh
         Oenw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912478; x=1797517278;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NICokERb9gzSMGVq7k8tAJ1/zfPc/1eYAgiUPKei98A=;
        b=F6i4EKiQrbqWyRrt9GxRb85i9dVMQPqSLYxu7a7mbU9JetWjv5GE2H0l9BxF8zxwpD
         Heq0+vcb96+NQBIWqMebXjC5UhYuYqFwteudNf7WLu2/Q2LOHSBH5UVIW78KgwjA4T4D
         ME3IH1rPuWs/cezNFmwZS/P+nwBsKzAstU1fgrrKYVHUK7n911dylY7hvWX1vyQbaTym
         ta4oRNHTTMNVpqoSyWeEp5PsSRONzzQOSnlHgwxWyJwBXaJ0D3O9YnYBGFgQFA8URJ/o
         Z34G6dBRJSvkzUotNzgI340NwyvIB4otFVK0OJVsUTjq70AW/xH/GmaCBieRjfq8MXvK
         Ksog==
X-Forwarded-Encrypted: i=1; AL+hErFk6u5UlRrqW5uL61YlEW0PIOt14k62W13bRRrcZzRaJRocx1V96XL/YdZfi+E1dwlek5KFsOm1mf+JbTA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/bL0/T/b532GSYZr3VS5tH3H/JeeBxWVn43VzW2TKSDQRQsUBg
	VbEMpViywFy+OfDm/FkmK4B9yUyZFeT6/C5F/LTURKXzBCv+KNebJYQU
X-Gm-Gg: AZFdTZdcNe154exEzdI52hJQ51aUPZi2KL3IO/ky6fucWMY046YjmFmh/8IhI1yD2qk
	HzzT3lfhZIzjb3P5bdh2AlKVKlDAKIHHKjzF/VUBU2Vh4G78Tbece/0OZmgxYmkHZXVY8zM6w6/
	Hc582WOFOY4MyHqH+QLm55+9bmqFmY+67ebou+872CTQxwgiQE0+KqfkWbDfpt1/s0/lt5nogXC
	j5BzyZU5Bo3ZOTpXCNXwNWLYl4IDKmRt0JXuqGH9kNP1wySmUZ0uNszUQxP/ZtMWO1E0qaY2oUb
	8ye2whtzBVtx2BgSE4hgr3m5a8ldX6ekAuNP3IvhJopJypp++Y0V7MriPbBZ8X2TTFLTrtrbpJo
	yjEAblHR39djT4kS2obLAKTMbck4qSwfIKZiQ3kmxHvmMln062Q3ENjPsfSxu5OoMAKpr3bbNWb
	E3TqWXDFy7MNRk6oPtIiIdhgcfW1JwGtzazIqoDMbbUf9KqAAyXO/Xl3bul8i0ad6eIgIA4FxdP
	MUga7QhN+Ry6Na5x9JncS3TjtVgv153ThGFwsltG8DAYydCKuWITMzI/f22ZhMolaSIZk7gpOPO
	rWV4F6wQc2AjMTYpHlat7VSWTFNF1WwEglybZcH1GoX4gdRhElBSsIR/qpeks/o2M0Wxu5SV/Db
	b8+lshIjw7v15vLjtRgKIxg==
X-Received: by 2002:a05:600c:470a:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bc19d60ae7mr52442275e9.8.1796912478068;
        Thu, 10 Dec 2026 06:21:18 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:17 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:41 +0000
Subject: [PATCH v5 01/10] dt-bindings: interrupt-controller: qcom,pdc:
 Document Halliday PDC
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
Message-Id: <20261210-halliday-dts-v5-1-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
In-Reply-To: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=910;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=Kip4egCvC2ShmIl9JGdEFwxfnwreF5bGvxZlW1rZN2w=;
 b=4Tfk9/RSFflOoqE8RTVKApbIG8ClOnFJW+ojwBmm+AQazZn/WVUEeTNDIxtifGTFn+DD2UqNr
 QAVT9hioRWRC7VlC0IzbOCnh3LJkVJfn6TZX33oYsJ7QLortWMBlcs/
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Power Domain Controller on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
index 8401d3b48e0f..cf20041e86c8 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
@@ -28,6 +28,7 @@ properties:
       - enum:
           - qcom,eliza-pdc
           - qcom,glymur-pdc
+          - qcom,halliday-pdc
           - qcom,hawi-pdc
           - qcom,kaanapali-pdc
           - qcom,kuno-pdc

-- 
2.56.1

