Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420899;
	b=WYXgjvVgraXRZKs2KaJdkob5QFnublwuRzT/eyhmZCMTjQSPulyiqbmKDOHygN31tsXG
	 j6cSaMXNF2N9bN5giI6iivCWDOHEuxZXcs/ZgpkgEh6pZsa9nUksG8DQmhePYqSkVM6W7
	 iTnkWnEAkmutJY0GGQEtJxSYmhWYhkvTXUNqIg1RmwqZ3VOSpCRINQTwY+NvjSbBX3OH2
	 5SCnbeDZgy0Cbf8Q0LS6AMlb7CsD8cZSGxndjrgy7cwrCAXPHh/a3pIhR2BQzV+U5MbgO
	 Qtgffa7/US4LopaykbI33eJZGgoeTYkcBHzt7Coc3Cl/4glhDoU1gk+ufFS3Ls54YAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=CKtc8mLNg2GmOK9eooar+sHTpLbqspDiwsKM/tUVR40=;
	b=tO0v7TYIur7QozMF3xub9oVbTtxeqlyELECxKqFbE8D7gHiyYVKxHO0tKUgkog1OGP+s
	 mUdBvtZMKLdsYC6JLmjiw0CERtxb59KH32mr3Z+lvnysDyThhFUljMWDCszT8nVTIlPvy
	 4vgz/JwY3nIVyBMNo/yPyh8d6O20xh+ppBEJDynYemCagcogDmNRC6Vn6Kb6v6UItNgnO
	 68bmQE5iJHcrinMa5JaFS5YhX8/dQNSSkVFISn6IJultRIhmw9Qsrv23FxouIuqahh2c4
	 NZKsGtSj18pIORdSCXOyQQUrYN5MAlLFyd20zagOqfccbDoko5F6ItKx2lUVuaLSq3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DPX8jR35;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2736B606A321
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 11:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2736B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DPX8jR35
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f4f5bf835dso13764705ad.1
        for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 03:34:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797420897; x=1798025697; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CKtc8mLNg2GmOK9eooar+sHTpLbqspDiwsKM/tUVR40=;
        b=DPX8jR35RFpo6JiK6u2maa/7Ay6vqj5Zot9p+QqOgvHwF9QPOmlgIzBF+Q2TccDMM5
         Qcfph4JSTfXAAx1zKKk03VtVAzTsh8cGNrt4CYULMfHsj/ojYmraIJ9njDuBVI9dcVrm
         zRzb5m/bh/WC34AqPNhPRO3orIxekFmIZCRBAIYoKWC1PlbZBi2EOAMVM23zyt0B3syA
         XMN6dnCNcM01GDKLdBSeV8xm0s7PBAxKduPNGxd8yGIn3Jf+vqns/jg0wN44M+fEqXzQ
         r7NrGiPxSpFkwFUDS2gGxPdwv1QEI2/3OHraLbvbc+q7mw9eOVuFUNjR5nHzehUkSEwT
         PpSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420897; x=1798025697;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CKtc8mLNg2GmOK9eooar+sHTpLbqspDiwsKM/tUVR40=;
        b=BTWvK9Rs6mbh1EqxP6FKtlTZt8P/gMZRI7+Lkn54hQs2MC2vN+wBNEztdxxxQtuY+U
         /o0np5k6p624UvDi+I2B9JdRCVQSV2kASSh7Nt2Be1ilo3Oa2PN8pQSH6MB3d94TAmx7
         scZZ3QuGl2pPtrpeCZYVIvLirIQxbpx5tLdACn1NbWkm91mg1nd6vLcGHXwRU1AftPjn
         8BitBVVlFl1ZQLWBy9JSdI2PZ2MYz1RRjnE8ZoQ4p/i9t5163QE4B5DppDsmKIi9KoBF
         EO5/OcUQLulXHUaMW+zqQ4UDbJf50ToemoFb86sFr4v8fppfsyykKA93JY8PbPRxpTbi
         nuyg==
X-Gm-Message-State: AB4q+uHvnIUQknpgXPVsp9TDucMoypJYs9dCyukavmqIhoI2Q/4j8hCK
	9IQiyn3GubGCrjdxXW/snbTG9q8Ezf4sTQORM/xJXS34/qWDeUJqSwxD
X-Gm-Gg: AZFdTZeLoAN3CgjMhtuxXpxPSem1JnwrKHHBappg5RzW59jLVkOpc1r3UWjDTPYddcA
	/4hinNkedE85HeIr4I1DVSYS7mK3SF7GNw9HP6tGJ8XthDEx01dnFfa8ilYPuCZW/wva0g61FBc
	RuKfKqaW4vyw+K/V8gsb/06fz0NEQ2brAZqzXvTd5J4RTH2i5JTbmLiWRErsxQFl3JQBvbYuAnI
	lyUGhucc2S0GdUhGPYD4/kzBiokv4dgfLuVc8e7i+j+iNa2pQltvOej1mvJw3Cva6Rb3HEONMiW
	7uzdb7fW8YAf+4fy/C4pZEfeRxuhiFORVJqJ2T9ofDkuFsDCffBvx+/PrD8PpV6rD+gEakCrKbW
	HatD0gejOhFSk2Oz1or8KrOJrQnUFmPezgQy9fN947//RbTP5uGFIGlyf6wjznDGCSrzUhhQNZ2
	dCfynifohNFE24TaO7SFUk6t4dezOvKoIkCA9qaDK5JeJLbtWJ5FO0UrNFiwFLn7NjFS5VuR6gW
	xPlrnCTePdakCfzAK/BI+L0FxnpHT+DCmFHvonj5u72ysNpecAudMdXEcKX7Eu0Rg4Lad8nloc/
	QB5kxknpBs4nZwuqa7fLt039WnguXgcjBPSX6PpFPfkYu/jzigMyWXo=
X-Received: by 2002:a17:903:1b6b:b0:2f0:25ea:8fb7 with SMTP id d9443c01a7336-2f51f1b1a89mr18571335ad.3.1797420897357;
        Wed, 16 Dec 2026 03:34:57 -0800 (PST)
Received: from [127.0.1.1] ([2001:fb1:d9:ff42:dddf:39c6:d718:98e9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563a5sm48720735ad.28.2026.12.16.03.34.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:34:56 -0800 (PST)
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
Subject: [PATCH 0/4] crypto: sun8i-ce - add hmac(sha1) and hmac(sha256)
 support on H6/H616
Date: Wed, 16 Dec 2026 18:34:24 +0700
Message-Id: <20261216-hmac-v1-0-c8228105579b@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Mz3YzcxGRdS2PzlOQ0wzRjsyRjJaDSgqLUtMwKsDHRsbW1APkBF9x
 WAAAA
X-Change-ID: 20261216-hmac-937dcf1f36b3
To: Corentin Labbe <clabbe.montjoie@gmail.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797420894; l=2212;
 i=woradorn.laon@gmail.com; s=20261216; h=from:subject:message-id;
 bh=/2eJ33zQB1P1FanpFo+eKQsijbCBW3oM0ZvES0BKpyI=;
 b=8X+o6BlGzSeRn4Gba1vhNURaKOg8SQlEosmQ8WvMjZpdcVFfWPrVhjkaicvoZ61y8ZdB72JLa
 Y9PKnRt3gT6CwrBmjw38fa8JnwWIFpQT4udZ5WKljyve/1+xzy8DhKd
X-Developer-Key: i=woradorn.laon@gmail.com; a=ed25519;
 pk=09CG5tPzKdbxTZ2p/lBj8R4qtV1fkOfvb7kxtXCzPdw=

This series enables hardware-accelerated hmac(sha1) and hmac(sha256) on
Allwinner H6/H616 in the sun8i-ce Crypto Engine driver.

The Allwinner H6/H616 user manual only notes that t_ctr holds the "HMAC
K1 address" without documenting the full descriptor layout or padding
requirements. The exact descriptor layout was determined empirically
on al Allwinner H618 board.

The Allwinner H6/H616 CE evaluates HMAC using the following hardware
pipeline:

        SHA(key || SHA(data))

where:
  - key is the block sized key, hashed with SHA if longer than block size
    or padded with zero if shorter. The hardware does the outer 0x5C XOR
    internally, so the block sized key is passed directly via t_ctr.
  - data = ipad || msg, where ipad is the block sized key XOR with 0x36.

With hardware padding enabled, the trailing SG is no longer reserved for
padding, allowing ipad to be placed in sg[0] and the data in sg[1] to
sg[7].

Patch 1 enable hardware padding for hash, it is the prerequisite for HMAC.
Patch 2 keep the document sync.
Patch 3 and patch 4 enable hamc(sha1) and hmac(sha256) resectively.

Tested on Allwinner H618 board using CONFIG_CRYPTO_SELFTESTS_FULL and
CONFIG_CRYPTO_SELFTESTS.

H6 and H616/H618 variants share the same driver path, but this series
was tested on H618 harware so far.
Testing and Tested-by tags from anyone with Allwinner H6 board would be
appreciated.

Signed-off-by: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
---
Woradorn Laodhanadhaworn (4):
      crypto: sun8i-ce - enable hardware hash padding on H6/H616
      crypto: sun8i-ce - fix comments for struct ce_variant
      crypto: sun8i-ce - enable hmac(sha1) on H6/H616
      crypto: sun8i-ce - enable hmac(sha256) on H6/H616

 drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c |  92 +++++++++-
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c | 199 ++++++++++++++++++----
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h      |  51 +++++-
 3 files changed, 298 insertions(+), 44 deletions(-)
---
base-commit: 4ea3d6cc1be2fcc91a3531626bec0a4d01dc85f2
change-id: 20261216-hmac-937dcf1f36b3

Best regards,
-- 
Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>

