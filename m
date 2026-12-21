Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822514;
	b=B+zBSm3Vw9FU4oX22ZfvLbDDlYIVB07A+n0TxmD79o342SgLXc5cEPQEZFXlxC4vhMVz
	 zmOoZ1aARD+ar/MwcTPPyh54s3JVm9IXu7ZeCMjUO9iWfNZkHmsuKMKOBymUrIDYJi3h0
	 Fpkmv+jWe/6cYkAVXx4w1Zo8mQw9EZZ1/hPjfLeuUeHbbYnmCZW+CBPedWM41CPQ2L0XJ
	 Rc2wtSsilfx3lKw6L0sQndIi2vNC/yGxMNWiuTpvCixwoAdHD0WUy4EOLWhUiGnEo6Uc1
	 4N1wb1/ejAc8iF2m86H99qzY04ZxoaFL1TCInbB9BuD37uM7MjgnHcBGRh7NrXyGIxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=raXL7dhcGpmQaPhfXDrMGIQcTh0bj1P8XvnfLVeXzt0=;
	b=hpNWqCMv61rhh1TnZQDLiRoBYjHCEwSS/XjX35X/dNsHP/kgPyboQ5PiH2h3YVzHblqU
	 riIVkHUk2BaaGgQeOOl0zNRNyLbNWMLovUOx+kTJUFOigSTvrcx4RCDK46fcCtUnNE4Uv
	 1YaquxxZFQwZRK+qWYBXyOzc7w1ztlNaRWW8yFrQjaOOacf4Lc/yrKI+Gk2+LyV+u7ysC
	 /jn7D0cVy58mpd859kg1XdoAOIMfgzh9b0S93hjEbI6mTNJ93Duc2m3n8WN6wbDcF1v6M
	 sILckDqmUaIxyyfkQMaFko1cwIFUbC0obfK7v2bQkcGVqWhmrMh5herUqjD7PVTO9Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g1zWWVlP;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44C8D60A262A
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 03:08:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44C8D60A262A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g1zWWVlP
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4f4095a7aso35464357b3.0
        for <linux-crypto@vger.kernel.org>; Sun, 20 Dec 2026 19:08:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822513; x=1798427313; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=raXL7dhcGpmQaPhfXDrMGIQcTh0bj1P8XvnfLVeXzt0=;
        b=g1zWWVlPTMTM7du8sfsWVTBT1sF2TckXCTVFOlyfK44vpY6BsqyaaRm7ECGGpMURac
         LT2ARd78rxM/Cvdfv+1ZuEWiys4SU1JJmfKAnd9I/sr4XjjIbeOT9xeT38KOxFD46sqB
         fhx/6Fqw3SG6ovI2zWjWIWkYa6O7uqmwAaUlWZcRJvn+G7QtjogDmTf0bdEeowqx4pvo
         mecftQAIr9/qstgeORdIj8S0yszZgF/fEerXzx4b6vrOUnd6ICfb+odpGiR9L+as2khp
         /3Uq3FdfUO4mnzFtNCvUvfNVyLYSOh6D9ok0mM584sLVriZoswB0drpBDfcZVyMzo4aM
         K3HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822513; x=1798427313;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=raXL7dhcGpmQaPhfXDrMGIQcTh0bj1P8XvnfLVeXzt0=;
        b=hfXJKh7JmGiKu2zyvqXqZhhXFDSvIcUook1K991Ek/jmbyUvdmnxRU1l2FqJlizSyp
         pmB20H48ZnoTf94wRFRWZ/1/IHdZBNpWp7pQ9r4p+ZnptFLk1XQPL+LYmFROShZfC7gX
         8xVRMB4bEcRcLZ1kwY2C9uXKWPGZSGemXHaBDIrx5v4NWKpvVTDWbWKdFv+syNRWshDT
         VBpizQc1ZkNOFuOAqp0QcDUdhtbPYeNeSZhbDxe6nuu8ePMVfo2JP9P4cuqbzbUyBVTB
         /28Dp6BkdsZcXLsCM1p+F0eOjwlf23CEp9Mvd3D3sImL3im7sYds9eKeJG82ERF+3sR1
         XijQ==
X-Forwarded-Encrypted: i=1; AL+hErFbYiSt1+AzWXOoYGZXuIZdaS+ZfXRnvZWHWXMRjWys/7loy+bfaFlfY5lUF9Xqpg8gOK9tig+oRFXxuUk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHp5FMQGUKkj0WUeqUkdRzfXW1mKltnJC/vGBIBbessytzhkFeU
	RU4ex2tqkJYAEnXjW92kXl0Lm1SS56rWnjOTIZQHNbd7HJlRu4HM/eQ6
X-Gm-Gg: AZFdTZcpnWN93/TqpgXeXxm+GaY1n5zuHiD5E0SwQGw9u3LiJ9cSRrPBBdHQJMOFmYL
	k6bVbpP7sdag8YTRQCLnW+iqqD/1Ol0KXZPJDOmbogXQGl59Y9giPRFouIoLDyt3I6eWayb/4VF
	7OUPbMPnUdhkiec+20ko20Gz4XQMV4ewJkeiAPJ8s1p0JeQ18hEmseM82s9NZVETvaRwIPKY5Iw
	4s6IVEwRwr6iKKrbKWEES3lb+nNC+yT3m2Gd7B8HJuVDkphv/aFQPuo0XT7jQ1GDFGHC9fBJCN7
	o0gE4gUrXnNQlQ08q/lRGSz44b2IQ23Zq2kLDPMd94jb29U2GyC57Um0tq0PMaui/vFasSrGb6w
	8j7o+jarSPLbja1h3QjkZXRcpMJAxIC90+jewekwivaNLM9EUgLMfLuNw/Dfc1dNW7IVBAPu/X7
	LSy4yCsK3U6Cn15oeVz0Jz+Y1+Ko4o+l3JeZfvZF2Sq2V9pK6jtp+lt2c0tU4ElJ/15yTt6CEIO
	MH0NpWgsZMbU3T1g6isRsuZShui66rpsHe8y14iC1Hd38Vrw76Zr/I9G8AWp+ApMUIgySrnE7YS
	OkhMhc2kKNiYdha6s6LWaHKUUZckznoGMepjSdW6wj3CLPhYRsH8Et5CVr/hHTCl4OLMvfMmkb8
	8dS1qJA==
X-Received: by 2002:a05:690c:45c9:b0:8b7:cd4f:ada0 with SMTP id 00721157ae682-8b8e339e59cmr18530617b3.23.1797822513313;
        Sun, 20 Dec 2026 19:08:33 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e5c522sm28532297b3.14.2026.12.20.19.08.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:32 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Giovanni Cabiddu <giovanni.cabiddu@intel.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: qat-linux@intel.com,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Michael Bommarito <michael.bommarito@gmail.com>,
	Xin Zeng <xin.zeng@intel.com>
Subject: [PATCH 4/5] crypto: qat - do not dump past the migration preamble
Date: Mon, 21 Dec 2026 03:08:25 +0000
Message-ID: <20261221030826.2625330-5-jameswidner2@gmail.com>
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

adf_mstate_mgr_init_from_remote() hex dumps the remote preamble before it
has been checked and takes the length of the dump from the remote
preh_len, a 16-bit field. When the dump is enabled through dynamic debug,
a preh_len larger than the buffer makes print_hex_dump_debug() read up to
64 KiB, starting at the preamble in the 4096-byte state buffer, and write
it to the kernel log.

Dump the fixed part of the preamble instead. A version 1 preamble has
nothing else. This relies on the size check added by "crypto: qat -
reject a migration state too short for a preamble", which returns before
the dump when the buffer cannot hold a preamble.

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Fixes: f0bbfc391aa7 ("crypto: qat - implement interface for live migration")
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
Not tested on QAT hardware, or in a kernel built with DEBUG defined for
adf_mstate_mgr.c.

 drivers/crypto/intel/qat/qat_common/adf_mstate_mgr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/intel/qat/qat_common/adf_mstate_mgr.c b/drivers/crypto/intel/qat/qat_common/adf_mstate_mgr.c
index 61c61a711..b261a0017 100644
--- a/drivers/crypto/intel/qat/qat_common/adf_mstate_mgr.c
+++ b/drivers/crypto/intel/qat/qat_common/adf_mstate_mgr.c
@@ -275,7 +275,7 @@ int adf_mstate_mgr_init_from_remote(struct adf_mstate_mgr *mgr, u8 *buf, u32 siz
 	pre = (struct adf_mstate_preh *)(mgr->buf);
 
 	pr_debug("QAT: LM - Dump state preambles\n");
-	print_hex_dump_debug("", DUMP_PREFIX_OFFSET, 16, 2, pre, pre->preh_len, 0);
+	print_hex_dump_debug("", DUMP_PREFIX_OFFSET, 16, 2, pre, sizeof(*pre), 0);
 
 	if (pre_checker)
 		ret = (*pre_checker)(pre, opaque);
-- 
2.43.0

