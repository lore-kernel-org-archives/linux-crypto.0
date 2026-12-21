Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822513;
	b=ykFEKSnR4lDcno9FdVQZD4HeQVqrFx28N8ihEu9lctwgS439fT+kcPsAy897276T0GCP
	 H5Qs+PjeVCR8SOO82pAmsQ9nfygjHGzPBOmZ63T/pTMa5B+nWNLxWXcVipCb/qGEqFGms
	 UXWGJ4hzj9W+GQyEZIIFX9v+8FtG9/5oT4Q0t1rdLI9IFV6o1YBx2skJAX2eis2L397ww
	 S9B/dIJKrYh7iQbYWVUB/E9GljernKaYROExBmn0Z+bx77XzR+hijMf+dAHzxNGGW7YJt
	 ED5fw89raO1tUTkMRrPBiaDOkRVebzimR4xVrYSP3ogK1mmxK5MQYnkV3PVhfmkQC1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DV0m+oTgzkzmdAsJoP4/TQlzC1lyjGdGRCqNWGFk8Ts=;
	b=NqFuxRoVo2a66GqQboed0r14NO1RuFqhXMF7AYY4zddT+FdckfskD20bV38KUqpnrEma
	 XvHVqj5pcDau4VcxWnGiJZbvhNUgpSM/8wnRtdMtQmF6yQvxq8f+Iz/Ft9WttbI10q4po
	 cMTdF6g06eV4YRpwBRT2p606Oqaow1yscO2A9RE7L38lKYwRwbj9A7LJRenP9ZmayMpP8
	 dwyY01mnP8Mlyynax7PrlXH21sDOblw8JkPWZvX5A/YcrHrrJmQ0TzeFMSqRblBXJLCJ/
	 67eYFOt0NXlHmqSTZ+W1ZbGl78t6sozFv5tqUdF2Q+MgXl0AQJVOQ3ywXfia1HCovOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AK/vr1AP";
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B649560A261B
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 03:08:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B649560A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AK/vr1AP
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b903d98bf6so3070397b3.0
        for <linux-crypto@vger.kernel.org>; Sun, 20 Dec 2026 19:08:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822512; x=1798427312; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DV0m+oTgzkzmdAsJoP4/TQlzC1lyjGdGRCqNWGFk8Ts=;
        b=AK/vr1APyzFlHqd2TG3vRui4Pd1Ea1o+ulIxZ4kOuCdhfGDnXs0b1ICPL+bqlkSNhk
         WOz+JhKEG8BmODIV695jsfnJcG4Wyyg3vhs55o7/lyPnv1tvMqZGqIIpcR51Qcic32Tv
         BuqboNJ2/IJU0o4m6A+0Ys96SOuHuWTW88fwB799zUF4auuxXZ+HqO28BW5yCNw8cscy
         eUkrRfh+uoEiotaLe4WVBekfvyFa0EPjyL29fJJdmRoavksxDrYZV+DF4ez2w3K0hxkt
         t2C3sfRLO4o56EoKuwbmiLmVD7TFyNJsYksE3ntJ86HgN8ZUUbgQx1ehYcLTg6rKBD5+
         xQ7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822512; x=1798427312;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DV0m+oTgzkzmdAsJoP4/TQlzC1lyjGdGRCqNWGFk8Ts=;
        b=A+OmDnyZaLhrCAKDuhFb0js2dTIUvdtACkTdD/E/doeh7NeaaXCr/VR+kC+X0qdl98
         GSY967aJ8arGSbKgifJViVLRmZ+O9QLDvJcAZN8BaUc870eHCdWJtHMR072cDF4P7dsn
         iMRc6D/Y0VKjwrIw4H1c0ts4MjBchMF6dcaJAlcIioswphgD8xn9esCcSUvWhn3CDrMA
         lwHGnex1hcrg453KBxfC+cka1Vc3AtY2gmfdIForpvfSUeLd8T0KRVkjSkCgVab9EQAw
         DzklcD0QabCXAqJIn/YvkjW911VwqgYoOuOsAK4Lv88wVd500r8e8zXq1FUBEESjnW33
         8eFQ==
X-Forwarded-Encrypted: i=1; AL+hErHv7ArzcF1ijrx89nLRi3qUPKvyimwLbZA8x4INiO0Y98F3l0dB9xDR5IzoXLw3Eezo0MIXv6phSTcmqVI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8IEHKsasTw32n+7DVYT7xUONv3LEXKsfCNTZLusIOfI58744f
	9KnNelcS6lLLQzjJkFLurasaNm+M90ETlQ3q92Hq2wh3Z4BhCqfcBGka
X-Gm-Gg: AZFdTZdX7q7MzT8Ta4Cg71jqrJvEBI4KgFFXCicsbCcZkXGkkgNDtEqS/sGyly77QQT
	llD80+DCmTn7AKwcp7xSBGKQNMKZ/EOpCDh0Xkh12LRWOMxgL91fOX+aMT4rfftq0agkL+npTB6
	SitH36gJMlaXZC900Bahw2qpSwSWcc1X2xzDevXnHe0YAbKwn020JFtV8lHtY5dUkrCoSsXJN/j
	2VYeQU5/JyOT0Qdm7IDM0q5lF7rXjy8rjooejK1dCB8tIOeT6gj/xJ3Zw4P94lOHhHo2itkW4Xf
	OSHe+GU6cz7OELtv06uhav2WdeMV0HAuXn2db1Jvs/MZKfNGffQe2uhLQORHWI25EhF9CPQ/NJS
	q1wtny+isEgiNpnNZQBU94SUmyGVd+40RvEcnKUv6o824tWr1VwCPi2ysGji/zOeKsw91JlLm4W
	zZ22TZ4dRQrstE++P/TeeRUfM9ND7lnZSwIjP76m2xTZL7FLfm7jVl6Yzb1LDsHRM7QICgMYF7B
	Gv3h7/ARKVd53aocV7Mxdbx5XZW9O7j912wXPZzzP9HEdjRTOJ9xgVqOxZz/+rA3DnUPoE3xcOZ
	WxlD+yo+crrv+1PrPL/s0e5U68H3Q49fMGd669h1IglXVrrB5axp9OlNnBpg/c+rJKsv/VYw54Z
	x53Puf4tA4zhn1Mk0brJPcKLkUdk=
X-Received: by 2002:a05:690c:e188:10b0:8b3:5314:54ff with SMTP id 00721157ae682-8b8e33f6430mr10762287b3.62.1797822511851;
        Sun, 20 Dec 2026 19:08:31 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e5c522sm28532297b3.14.2026.12.20.19.08.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:30 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Giovanni Cabiddu <giovanni.cabiddu@intel.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: qat-linux@intel.com,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Michael Bommarito <michael.bommarito@gmail.com>,
	Xin Zeng <xin.zeng@intel.com>
Subject: [PATCH 3/5] crypto: qat - reject a migration preamble length below the header size
Date: Mon, 21 Dec 2026 03:08:24 +0000
Message-ID: <20261221030826.2625330-4-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221030826.2625330-1-jameswidner2@gmail.com>
References: <20261221030826.2625330-1-jameswidner2@gmail.com>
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

adf_mstate_preamble_def_checker() rejects a remote preh_len that is
larger than the buffer, but accepts one that is smaller than struct
adf_mstate_preh, down to zero. The section list then starts inside the
preamble, and the magic, version and length fields are parsed a second
time as a section header.

The short length does not by itself cause an out-of-bounds access, as
the section list only moves to an earlier place in the same buffer. It
is still a malformed stream that the driver never produces:
adf_mstate_preamble_init() always sets preh_len to
sizeof(struct adf_mstate_preh). Reject it.

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Fixes: f0bbfc391aa7 ("crypto: qat - implement interface for live migration")
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
Not tested on QAT hardware.

 drivers/crypto/intel/qat/qat_common/adf_mstate_mgr.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/crypto/intel/qat/qat_common/adf_mstate_mgr.c b/drivers/crypto/intel/qat/qat_common/adf_mstate_mgr.c
index ca33e7166..61c61a711 100644
--- a/drivers/crypto/intel/qat/qat_common/adf_mstate_mgr.c
+++ b/drivers/crypto/intel/qat/qat_common/adf_mstate_mgr.c
@@ -83,6 +83,7 @@ static int adf_mstate_preamble_def_checker(struct adf_mstate_preh *preamble,
 
 	if (preamble->magic != ADF_MSTATE_MAGIC ||
 	    preamble->version > ADF_MSTATE_VERSION ||
+	    preamble->preh_len < sizeof(*preamble) ||
 	    preamble->preh_len > mgr->size) {
 		pr_debug("QAT: LM - Invalid state (magic=%#x, version=%#x, hlen=%u), state_size=%u\n",
 			 preamble->magic, preamble->version, preamble->preh_len,
-- 
2.43.0

