Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914080;
	b=CTQtQV/JuTObqAxzSLIn9zuYV9deidsvjccFUnkPBzf7ajRviBrebrvWhExGK0lJZPLV
	 9Xw2RWcEc8UoLj1SwqoLH/2WeoRuVifRbFJce2kiFEWlQ09ET4uMN1ELA+ful5pg1r7gt
	 bnoFtyeZaReoEfu43pDgRuE/zzHMy8GY7qjHNCRoJHqg2T9StFGMw8w0kAnsFIsEp+R/x
	 Tab4NTzEkkkgX2oGFSq27XLnx0O0KA4dKkR4iSDggPHIfYUIXquiXehK9bvOJgwvQBG2U
	 HqQh1DIGhI0gnhQNwmjBLt9jw/wpUEhU5juh74Ssa6gBMzNXoA9qvAZQg+64o+Ch4Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aLvEzEloJW2QKCtcBhRLCEQwE+2vtNOs+XHi7nEUQ+4=;
	b=sfMF99FYlkmnZ1ywbNyQMBChvv/+JQw7JM02CvVN5MF9QxcBDQebeAJZL01AzvvDjSuv
	 t62iBrvWS8BRa0ZssZAjY5dLnZXevxA9Gve/oz3W0atpNZ8ciJCSuwhn3PrEcWzpY7s7j
	 e6SsLgZkZauyIV6L4Q/vX52O7HOEyXu7pO615DluCloalb3u0xM+YzrLiRt0ATg/Xcfzh
	 roi97UhePpKA1DHzNv22QPetrVuSIubQyFNhMtcfIy985YsBXt9UWMTIzkGW6sMFEQPOt
	 BlgFj1mcTdiULv9sSvZFXy1nO2Of/z+24V8X2lCCMBByLoxgmuL53M+Lo8DAzyS6aoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aUVeC+sP;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03EE0606A339
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 14:47:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03EE0606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aUVeC+sP
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc1cb35093so5377025e9.0
        for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 06:47:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914078; x=1797518878; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aLvEzEloJW2QKCtcBhRLCEQwE+2vtNOs+XHi7nEUQ+4=;
        b=aUVeC+sPh0zTBytCsXRG8cmIrQW70ahTOz2oYvotJVoi84P0jjL6XyQY44SNJv5mze
         AWwI7WLZ/HEmvD8hrPzYsWGkkzFAWvgd2+58wC18aslFMZozPBtTYLXjQuMWzc+llug6
         LJuA4aApfnx09rgGVYHdmwyeiyDT9j5OlB9jK2W/phQS4es33JwfxDJbcB7G7xgVDKGY
         CZpRP9LVYYvgUBTrQfyUifOhbX10T2CJiR5Izym/8mYcPn2BEVoFZNqODvr6c+QVmO37
         wQnTGUW0ZqcItw6IGbQ7twgZF6X1nPTyhw/vW8VHZOFfi4cGzsLuSMtZff1U3BPpvXbv
         aZ7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914078; x=1797518878;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aLvEzEloJW2QKCtcBhRLCEQwE+2vtNOs+XHi7nEUQ+4=;
        b=PQmpUo87i4tc7fldcgzRD3BTIr6+0Q6iSjPUyhs+p1DrLZdIyGgWeL7br+3PkLrrNj
         qNJtvpRXg3HlDkrYhGV5pqXr4S3EoLDSbaj0Eg44V5OWBabvKBEAr/DEnV1H9M/ilMKh
         fF7ZN9dZ3oGkN5944WdUfHBhm5ayIIWp3RUVv5D/e+eacIPM+r5sDNtqSvfziqpw76CT
         wIac/PnHF281MljD90SLWain7xaafBtuzbDtlTi6jwJMaQVkRm9Buh4ZWxZYqw49DMqJ
         lZ8+aC5ryRQ4PGfDsQs6CKN0hTRC9X3/iJUsv4tGYJXzbfiGnPsmWQFLmnp03Hkmafmw
         z4IQ==
X-Forwarded-Encrypted: i=1; AL+hErHXOnOUcBjGu/8SFKz90V2EfmTcjdTZ+sd2G4o9EBnru3HJwwusq94kZfomiPC461hPVJc5/4FvfnI8TMA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/HPEGJFbn1OmoUbBUOt5zyNYw0rAjeFPV4ahjFF0g/QOyBzpmN
	oU54ecZF7ryDx6sHKYtYMuY1h1QxT/DslJFAO2JZ/Glyr7tJDayl9xQX
X-Gm-Gg: AZFdTZeoeZvoEh3rSyfclZ1MkYvOZYVsjf/QLjdRycotB99S22b7bduNVbsNx4jQXwa
	9feXnb5S1Rm1UAoBg0bX/piiaxCyfxBee5pkyRnvw/t8lYkBbkACtvXBEYFrspvzutAjiyG6huy
	npFBzf/aCr6piK0aq+dj8+WFYfBLQmJR3Gc9XU0g55uq54BOkFM7dt0trkyNjDenknOh3ShRTJC
	pdLfHCIqjMG/Mf/pJ+2UuM01A43xMXdFZc4lrGjs7h7UJs8MTPmGvUXpsFTiWuqweX34WR2d8TA
	OKNmf/S43dJbgPxN9kYEMwWV4Z02YkxGQEGI05mrSK4Wp5GKKbCjkV4J7DQ3q8h3Ixr0Ic7Q4BJ
	tavPCqFIsxOKe6D3LpyZrYNF8CN35GerawJxLnB8WO/j08grXZxoF5Cd0wIRN6G+uLjSRmAt7cX
	Y1VSQF7I1yvteLnCEY88tN3QxmEgAgqOU9s1rIJt3LcBGqevNw/M/QIzqLzphnRssoDvZj++mBJ
	bKwnFwQ1x2ZlQ3dPLqFUIWgAkP6JSYMTRRnB+R5i2zRRwDlghrMng7UYEPqFUa0EaAmWpvqre6Z
	T+dagK/yFBj5w397wYJ6yUBEw85eYXgH4hlUXroHt0lxlduFgsH0M+gzNIsbm7U=
X-Received: by 2002:a05:600c:c108:b0:4bc:2434:ccba with SMTP id 5b1f17b1804b1-4bc2434d488mr14909235e9.5.1796914078321;
        Thu, 10 Dec 2026 06:47:58 -0800 (PST)
Received: from flare5 ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02585dsm66405405e9.11.2026.12.10.06.47.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:47:57 -0800 (PST)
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
Subject: Re: [PATCH v5 10/10] arm64: dts: qcom: Add Samsung Galaxy XR
Date: Thu, 10 Dec 2026 14:47:07 +0000
Message-ID: <20261210144707.3847891-1-lightofmysoul@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-261308@kernel.org>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com> <20261210-halliday-dts-v5-10-43cdd5b695dd@gmail.com> <sashiko-outbox-261308@kernel.org>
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

On Thu, Dec 10, 2026 at 02:34:58PM +0000, sashiko-bot@kernel.org wrote:
> - [Low] arm64: dts: qcom: invalid chassis-type value headset for
>   dt-schema 2024.4

"headset" is in dt-schema main, it was added after the v2026.09 release:
https://github.com/devicetree-org/dt-schema/commit/bcb597bbb0c988b490fdd6ed08d023d6ddc538b9

Stanislav
