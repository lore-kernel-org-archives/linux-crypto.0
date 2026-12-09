Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835658;
	b=opCwNV4ITchRUfsVRZYbvKq8TXjEYs1OVeZzLHXsaCtzaUZgeEHfPpvAmwxseU6lLzBx
	 y0nJMB3E8lxnXtmyg0wJzeG0JWekNY6VBwZjeGsY6CoX3x4gne/0AelB9URZ7Vmxmj/Uk
	 HXXnx/RT4cq/y4Fl/EQ2J4zb2dSWRILNTcbUrZ6mblhTgXVgIL2KB6LbXii4aJxFkyHpv
	 IfWUyfnkGC0t162yD8I0h7R+Td01DbUCy8sQ9DwRX6VOpWr2S/ub/WC5S6VEl6oyEKrW5
	 b8afjwdKHz/pxJttOfZq9gSvnLSaGfMPjl76k2r/NbcYykTTVdAzQ7dv/+VXtdfVR+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=O/TBApe+wRI4XuEEwI/jM7YkdTAydGoDr9GZZbtOJkA=;
	b=2ULWBXdWYxWyDMGHj868KsYwsq/qx33s/e3MGueRMD5TDjtJeBxUI3It/X1llbyWV4Xz
	 Z5EVpOFw2yMumA3t1nYHMIzfpkU/sJUMten+1wha8K0N57dAV61Xh+5BffHNjErbvCdBj
	 wNWtHChdVmAb7nvHZTL58YWq4C3K7NctPCq7/sFloQxRBujg6LoF+8l5C6HQ5Y215pjBq
	 gsJrocZKgCVxXF21kp4nRJsPl8whO3idSDIOFbyi4XLBZLLnxaArW0q0PWbeY+oR9pAwt
	 WDXPwvo9d6iaMACUFA3kH8WwcQib1Rmb0ARouEdft8zBxBQguqo8GLuEe8cmQe5ojWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PXg4ZmKT;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F55606A688
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 17:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71F55606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PXg4ZmKT
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso521528a91.1
        for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 09:00:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796835658; x=1797440458; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O/TBApe+wRI4XuEEwI/jM7YkdTAydGoDr9GZZbtOJkA=;
        b=PXg4ZmKTt3h096NjE0ApXTn48T+2qMKWYLacTNjT4zU62hoq+oQS8/xAiB3QH6YDHP
         K6N/qe/T8uv4wZfw28zxTY4KselDHlw5XdsgImcYbfVOuRCb+IYQLOQ8PF1efHioVkV3
         nbyXlZbp+WBEe98zmj/CyGAjaOmJX2giVKRrR4zAgEEDPS0DOS0OXtXifz7GnkwP2EEU
         Kpe+fCO7MmOXiY3J/+3R7t706ubPyCQZwDxnibkeUkFYlqFUs2cpfT7qO1qhpPy4v37j
         9eXE7Ih1celSTch3hhDlDaNpV0kQF2z3ydvCFscqBr3fCztHl8ExLwff3h4tjFheCl/9
         vOhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835658; x=1797440458;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O/TBApe+wRI4XuEEwI/jM7YkdTAydGoDr9GZZbtOJkA=;
        b=t6HVyyxHb3BRdqktPj8pswMddRwcZ7ieibUgeSP8UJ7JOESarGbGxACZ2PuMgbuVqM
         3wWAFkqLMI31v6mCe8sLax1AbvwM3T9CL2brGE28y2tvjG57mwuT5aELAclPv0iHljnl
         zhxnk9HgMq3roqbLI+kOg25EVXuqp0Eip+nD6QIwY8WuK+7uH6yZVVrHZAmfjPt/oadt
         2ylaj7uE7J7DzWNKsZXHAso4yNg2gU6cQsgCqL+iGcGppNjOikFYI/elSBxu6sfVTG/U
         AEUcL8ELs3mgaYHZLNwZRRR74855rLv9kHiNUd22sxGGVz6YywtnwTmFr1stbGDvXu0+
         ywuw==
X-Gm-Message-State: AB4q+uEpa6Z6pDaSa05n9/4EG9iLf4Ix4lT7Lodlx5SWoS8eA0eqiVGZ
	Ji4KEJDkfNg4p6EWQQp13bWkmDxSU6kMrbLzlY227PCXpdMxQkTtDG8f
X-Gm-Gg: AZFdTZcr2SGarrV9X0ZgU7WVNZWSBTf/RSIW5YE99+Qms3qq9boqMzTRyO6Wedi5s/7
	JHHWymR+cVotQvCQYzoXLXq1SESMovQ0MLIdGhMxo56jHcPi17Td4DV6B9z9jhAVjNPJ/9P8tpk
	JFYPV3dAD7RCdBTpQR0/UebvsboICtCLgisqQ/hIbCDofCmlAOYFY0/xl+6wDhj3cpWAWHINZgn
	xty4ZqZvLQZnivSP/UPwe1SGIHlsfj+269nafvzF+03SYnnjA85lEcGD6BCo0xgbt5oNzV4xb2A
	lIpilsT7T+LbpkSiDQHdE/EDCcusKiuRwQfcIzcQI7dro+veVbIOkWqNkvldQUNaqCsCNLj//+I
	Nq0KdBiYNQDBow3R06XCn3xhbnQg0KLIbXbYHXZFYKFd2zbIsMciADzo44D1gHfsJbjx5jibw+b
	yJcRBE7AdRnPsIJqu7jNuvfT4jTu/iHkxX9TLhTh+Uqi7n51UsdkvEbN/osIGlm7CLqjnPCRioD
	Ot/Jt1VhHU/yPF60WQgWU9e3o3dmrzx+6n4m7C9XxticPgeTnRBi0TAC6/BT4sKmUz9TDGhGsQc
	l1hOAa7cLUndqRbYGiachUDkjIXJ4w==
X-Received: by 2002:a17:90b:57ed:b0:3b4:409:f173 with SMTP id 98e67ed59e1d1-3b86f0efd8cmr3743133a91.5.1796835656858;
        Wed, 09 Dec 2026 09:00:56 -0800 (PST)
Received: from mo-topc ([2001:fb1:da:b0b9:4c8b:9e70:e402:9f6b])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d297c9fsm49991a91.15.2026.12.09.09.00.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:00:56 -0800 (PST)
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
To: clabbe.montjoie@gmail.com,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org
Cc: linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-kernel-mentees@lists.linux.dev,
	shuah@kernel.org,
	skhan@linuxfoundation.org,
	me@brighamcampbell.com,
	jkoolstra@xs4all.nl,
	woradorn.laon@gmail.com
Subject: [PATCH] crypto: sun8i-ce - fix comments for struct ce_variant
Date: Wed,  9 Dec 2026 23:59:42 +0700
Message-ID: <20261209165942.245898-1-woradorn.laon@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Update the document block for struct ce_variant to match the current
struct definition.

Signed-off-by: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
---
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
index 468d99bf5bf6..2404f5c9b106 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
@@ -127,10 +127,11 @@ struct ce_clock {
  * @op_mode:	list of supported block modes
  * @cipher_t_dlen_in_bytes:	Does the request size for cipher is in
  *				bytes or words
- * @hash_t_dlen_in_bytes:	Does the request size for hash is in
+ * @hash_t_dlen_in_bits:	Does the request size for hash is in
  *				bits or words
  * @trng_t_dlen_in_bytes:	Does the request size for TRNG is in
  *				bytes or words
+ * @needs_word_addresses:	Does the hardware use 34-bit addresses
  * @ce_clks:	list of clocks needed by this variant
  * @esr:	The type of error register
  * @trng:	The CE_ALG_XXX value for the TRNG
-- 
2.53.0

