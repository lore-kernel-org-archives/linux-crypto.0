Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913904;
	b=TBgmbFKH9QsuZfnAyzyAf7uVoufkuNe6Bb0Uhk0L3/2ddzBMbjwLPuq1kux8gBsV5Tus
	 Sv5iaT91b8rabyv5jD0L9HAeVYBUsYj+awT3ecaRc8VCxJ1Mrq0yh8rpQERjJXQ1Kx995
	 czWIVGv6+W/EmuQjOBKLn0WImAerxXutmxOr/nyxSs40nnEn+7DlLPfEoJ9izuftMpklz
	 ztbRnK99qyof17+QYjkb6DCfBNkonKKipImp3WeQ6oIBN2SA5L5RDRO+t+UCYwBvsDSMv
	 YwXHG7YwX8+ou7hxREX0UUm9rhTnakAc5R8W0fZP65Z62duwkg4U6ebvUuig2b+CAIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ngJbzwJjuc3utwKAjsamT3UQWpYoZM/ANxOgFgERggY=;
	b=pvKKvvnxjSu51eUQDhNUImmO/kmeHmVgA3FdCW600dXTf1LWI7FjjdL9bpfQeX6mFp2g
	 UOLR7JgNhuuLospJ3TAXErINhgRrnrbqlr/HnrZyzWJ05QqHYv7rH+R1gnRTowY1fcF8y
	 lYyRa+XqvjROQ6B3DDuLSmQGuWc4Q1irScvp8DgByvVH6mR7tnLaOeLhpHU+auwWow6ch
	 iAL3jxipFlDAY488Cx5STobr63oko0Swa1AI6zX2+FA1I+tFE7kujBgHjABq/qaOngUnX
	 DXverC9zB9gM/fL/v3b5bzy1/4VOS+a7gLKaT1sRiaLdk00s/Wi7htg5agrQR6bjp1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PfEU4kEL;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D03F3606A32E
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 14:45:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D03F3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PfEU4kEL
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48e47347279so1373546f8f.1
        for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 06:45:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796913902; x=1797518702; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ngJbzwJjuc3utwKAjsamT3UQWpYoZM/ANxOgFgERggY=;
        b=PfEU4kEL6tbjPXhn1NRQpW5pktbtJMOhTeN+gijsOKWKln+rdf9EgLL9W8PAnAnwtc
         /W69H3R9pzZWIelogJs2HbBa07azyXQqqjhBa1SogUQEUZps0xFH1wR3frvDzlgksa/z
         TVp+D0bMi1dZDBi41Yi6HzC9sbkkChWeUHmLaBrSER3gySdW1ax/Ke6LYLnZbYrTKswq
         emTfTyHUVLE5HB4ux/0e683/dYYKjbu0DuLp5niQltNpd7iq22PMb+53ghfUrJksmRq+
         OW80czMQMWeQVT/miCsIS1tfRy68SOAlN9tjgsU8QrxVFkJQjX8ubsv2KAwrin0xJhup
         +rhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913902; x=1797518702;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ngJbzwJjuc3utwKAjsamT3UQWpYoZM/ANxOgFgERggY=;
        b=Y3cQikmmXfVyFl26dPvXups6c5tHxslLfTCiSqg1456sBGPX3zxRxghJV6FFILSErR
         bQ+G6XLvlrsSpF/9GuzPygBfqVheq7JyWLMFht/UUT8iv564zHa6llsbkiTcWK1fAN8m
         NvcAn2ckvD9wD3x5uExbpbQCDT6VYATCHdc//T9E7w6FnW0SdyYumd6aaEZ32HD0jrCn
         4SSSEltmG2/TdUmW7XxYUSXpDAa3ckFil4752SYdg5ratJKvlzYTkgYzqLui2X6KOIWC
         Q519HuHa1DaMppgtxFy8906rg4fCCDQW8SpXAkUVr9GcMoVGxwJ1PE3xja0X49su07pk
         IzsQ==
X-Forwarded-Encrypted: i=1; AL+hErFvCsHc+U3qLJhuSxr8HzdanL1TcG4o6JYJ8uvapV11FRz+yQod1mjaGZAH7GYTjdx95q2jf9XLCjiPRgA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGq8UONwjsdWSqHeW8h9niuewZz5tWDjXen7JvM18/YC5gy7Lkv
	4I1Qk1XLx++51nZhYuY9NmWkn+sH1q7kq1h40wVNTHow8rFZGzmyLrBQ
X-Gm-Gg: AZFdTZc/VfayjGYIDuzOSuaI6auHThsbCoZO/u8qkHmcMqPbxT+cLfDjrUL/CVy/nvY
	Zyzjb9P3ak5+GXyjuTVBHAq3uMmyiiXi2KoBSPzActPyWAUI1EY1dNocwO9wcThr6ERVEUyKfMd
	4/PEFMqhrVesuIQ0E0150SaHiGhH5bz+jXQOOoZqI8qFdy+i/lSmzeOgJpbgQeK4xS3FTxj5xQF
	/8tEwd94T3tz5hFvxflRdJwj12wqgfRl2zEba+RlZYf9jIDcu4UUKuJYQDVY3vMuQDp6kcJpUoj
	mX9gy4AqcZv0shGd7JlxvWX7wKVjmADmRt7fUDUhtIAeZ//ExwD0q4/e8lEoWAhseL35CJVrobk
	HOxgoEIdV1HC0dqBWBLOWLZdF6CLfNkBRboWShKkhrinidXXqY/xMX9VaZQYOh4pewXNfSQCsIm
	FjZ5pg96NKT9VE0LT8wFo4WO+8zMal9+TLYET0ZZPSPVWRg4Oap2r1GqRbF9q8IwoFeNG2Sv6c5
	EQkzQvGAhV8cVgQEsnvGlAk7pWWRlRHejWJ525ANWorpCIbUC3WAMwlzQKZaSH4/UHHZYfR9zhC
	PrkHwm0FZzgvhb7Cr+MW//bNDnNVRX/dXqgu4b9nl2ZeCoC7Oy8FfOzKi4MugWPG
X-Received: by 2002:a05:6000:238a:b0:4a7:a52f:a2be with SMTP id ffacd0b85a97d-4e046db9c8fmr12638774f8f.13.1796913902252;
        Thu, 10 Dec 2026 06:45:02 -0800 (PST)
Received: from flare5 ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5a66sm14148046f8f.10.2026.12.10.06.44.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:45:01 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-crypto@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	olteanv@gmail.com
Subject: Re: [PATCH v5 09/10] arm64: dts: qcom: Add initial Halliday dtsi
Date: Thu, 10 Dec 2026 14:44:37 +0000
Message-ID: <20261210144437.3847304-1-lightofmysoul@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-261318@kernel.org>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com> <20261210-halliday-dts-v5-9-43cdd5b695dd@gmail.com> <sashiko-outbox-261318@kernel.org>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Dec 10, 2026 at 02:37:58PM +0000, sashiko-bot@kernel.org wrote:
> - [Low] arm64: dts: qcom: halliday: undocumented qcom,halliday-tsens
>   compatible

The binding is already applied and in thermal/linux-next:
https://git.kernel.org/thermal/c/07e4cb69582e

Stanislav
