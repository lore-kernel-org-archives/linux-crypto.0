Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447837;
	b=JvCnQ2/WPj7BUjBpsu544lJCv4RDAk83G1+BnypCt0qcO0/buVahHbOkAu54RGM1Fy17
	 olecixsV4HbIkySr5HPNLeMvKiS3r98QzMxNwK9WIMTySa+/c9wYF5N+XfxEUmaUrF4mP
	 p4T2QgERNoVQyrGOlcIfnLzFO3LC2JrwggbpX7k+YxKkdjvR/RoO3weMnD9EegggfOJ8q
	 5v8dHsaZUQMZ1XmW6C91vUEMwue1EVCy2FYTBM/bYolJpK1DoxTlCVB/vaeMyJQ0DyeZF
	 NEaBnCyytH6K7MZ1KUzVXa0mlG8WO0HcitCVMOOjrFWFcys/xil/ArccU2RdODtAeiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Cr/xJdn456hF4LshlQnSlw8nm8UucpqdzLbKR8h1b1I=;
	b=sUtk6gzkR/0x9AVeCoRCOsu1dq6Ch4ne7/KuIQxb8+zeBUyOU2GczF/KLBKYgX1nzbtg
	 xQmmOeQFsL393ElwV8oRd6BYnCLfzL7LicAIGZ/J5ZkeV+mGdDyXsZyDFoHU3kHz1TfgC
	 chkHqV2ZIafIsnDprlTmguIhFIU3Be5N4Mz2vI63H40gwChyTghWJ/Bmnm7XZN66Cn5Fo
	 doHZW4XwWTLWN/ooACZswHJjrHxWQKujDj084l7hSCxvV0h81Yb2YH/Y/z/ZzCLrYzs0a
	 7MQvIq90xcM9OkjjGhkNLBqkZxqAyTiSVZtLr8ghNjiR8QXJczI3QO4RaoB1nzdUtdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=UXGqtosh;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB9BB606A682
	for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 08:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB9BB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=UXGqtosh
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1d97764b4so4018346a12.1
        for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 00:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798447836; x=1799052636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cr/xJdn456hF4LshlQnSlw8nm8UucpqdzLbKR8h1b1I=;
        b=UXGqtoshYJillUa2IvVPoy+BEaSsplijimjCLHA7NwRmfQ2oScM42pLgpZth6ZL21t
         cYiZOTv9+sjkFsUVKk/A2I7l7kQFCSI/iqQsHQKd6kkWo6d310OL/uHEl+lHHVAN0Jos
         12tTJt1YQTVGEMmEMfDj0SgtD5rqEmHI4sX2iI/XNOyQBRSz0zGMmZWUzcnZfgxbszgQ
         c4HQvUIzEeBA+FtclaEJ17hlYD7hWK6TnEyr74DPOEZE8Z3Iqg2MmvjVVKodfz+ZDegK
         S+Mi3u0sYiJRaegQtJtE/6dg4jxo3a9K/jjJUUZumBkhmOl1oaae0cuZFu+SKIj0TE0V
         sirA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447836; x=1799052636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cr/xJdn456hF4LshlQnSlw8nm8UucpqdzLbKR8h1b1I=;
        b=nY4hh745Z3EdB9bCdeLd0/ARuK8ElfyzDJbKM1M1bXlrgFJQL45aUK+iJxOqvrEEwu
         9RWFdySeUbt4AMMUR1kUOjGyGcZ7led/e6jAw84a74R1Y/RxXP2AJU0+JHK+75S9gNMp
         hdYSwQRYGZSCADnjWTPUvsGdR/4QwjR/hAYRhAOd9Wbn4C4fjz6dlw8q5SvlRPN3CFKH
         fwRWfrh1T7qGy7gnnm5RQFr5PyTfDwYpMTV6Ai7HklNdIA9Zjir0Ybp1MJvcb1s/4x62
         odVCDtxS21YKrrMK6HrjB/twlAnNvQBnC1OqfyLplEnQom/g5q2QAN1Lh9DJvwEiTa1h
         /jKQ==
X-Gm-Message-State: AB4q+uFmiTUi/3ISXbLZfLn6j1s9dCEUXftblLZraySWPYrorD8Y62eX
	iipZLA/JtRsaXFVWIu39sdbOFiZPU8lrOdeeg50gjJ+zMnRZJT+ZoV+ibug+ou/9rSZD/TGbb6D
	sMsrk
X-Gm-Gg: AZFdTZcjiiCQAQpV810ZTkdEyT1KwXdZ3TaMVBzsSHp2H7XeNErWcTU3dvp1ZGr8KGx
	d95mcN2tDDdJet+hr3Z5YLw7PpRYZ4NWOsIBebCopG1lHxyHPAbOtpi8xX8rnSs51p448JP27wO
	oOjstbA3TBxAMtU0IdMjzoHmYTF2BSWZgzWg12S4PHVxr8bh239qYZSIAv1kkNqOwx37H6ofPyY
	yhQes4tRm8PrLOG0pJ+K73bxRMT8D2xerkgujfSKTb8WnrjZPY1NQxxO7UHDCrXC4n+O12N0M9c
	XP6iw1h8OdUQnhde4H1wameaMjijhjbQ9hpBAMMv13vfUpEI0rzN0XwfaCq0+cwnvCcAGuTFGot
	U9kJSeUKUkUwsfzKe5h+DBT8UGlLiSppbtzNMV/vtq0ArjKHYA4Utc4JW8y1UP9AkDZ8Qqn5cG5
	uyP8aVnMs1QSXuMJLtN5wqW5g8fMOkWapqzwZU5BlRDwn9pVrtnp3ehd5N7RDwvP/Mw3ouwnCBM
	uMBmwJzc4F/DUDCDl+pGQ5eS4mrVhvKNS7Idv2VbSrDJFJ4aeiFKCTmdE/PP2BkHUys6I3xuVwz
	47hd6LlXCpB+4M8XZJxAdr3dtbHipyp+O7M3fwr5dr/BcIKxV+nu6X5bE7oxb+NRZtKdoYOA/RV
	9Y5s1BTvHhmkpIzDi8g5KWmeq
X-Received: by 2002:a05:6a20:7f8f:b0:3e2:8114:12e3 with SMTP id adf61e73a8af0-430dd91cf10mr18010286637.41.1798447836089;
        Mon, 28 Dec 2026 00:50:36 -0800 (PST)
Received: from FJ7FR2JRQ3.ramaxel.com ([63.216.146.178])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4533f8d57sm10190731a12.25.2026.12.28.00.50.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 00:50:35 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: linux-crypto@vger.kernel.org,
	ebiggers@kernel.org,
	Jason@zx2c4.com,
	ardb@kernel.org
Cc: linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	tytso@mit.edu,
	herbert@gondor.apana.org.au,
	yuanzhu@bytedance.com,
	cuiyunhui@bytedance.com,
	davem@davemloft.net
Subject: [RFC PATCH 1/5] riscv: vdso: Use Zbb rotates in the getrandom() ChaCha20 loop
Date: Mon, 28 Dec 2026 16:50:18 +0800
Message-ID: <20261228085016.2822-8-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
References: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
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

The vDSO has its own ChaCha20 implementation.  Each double round
performs 32 word rotates, each using two shifts and an OR.  Zbb
can do each rotate with a single roriw.

Generate both loops from the same macro and use two alternatives
before the first round.  Enter the roriw loop only when the CPU
provides both Zbb and Zkt, which guarantees data-independent latency
for roriw.  Keep the counter update and register cleanup common to
both loops.

The extra loop grew the RV64 vDSO file from 5632 to 6144 bytes in a
test build.  It still fits in two 4 KiB pages.

Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 arch/riscv/kernel/vdso/vgetrandom-chacha.S | 47 +++++++++++++++++-----
 1 file changed, 36 insertions(+), 11 deletions(-)

diff --git a/arch/riscv/kernel/vdso/vgetrandom-chacha.S b/arch/riscv/kernel/vdso/vgetrandom-chacha.S
index 916ab30a88f7..78f603fa621c 100644
--- a/arch/riscv/kernel/vdso/vgetrandom-chacha.S
+++ b/arch/riscv/kernel/vdso/vgetrandom-chacha.S
@@ -9,6 +9,12 @@
 #include <linux/linkage.h>
 #include <asm/assembler.h>
 
+#if defined(CONFIG_RISCV_ISA_ZBB) && defined(CONFIG_TOOLCHAIN_HAS_ZBB)
+#include <asm/alternative-macros.h>
+#include <asm/hwcap.h>
+#define VGETRANDOM_ZBB
+#endif
+
 .text
 
 .macro	ROTRI	rd rs imm
@@ -75,6 +81,7 @@ SYM_FUNC_START(__arch_chacha20_blocks_nostack)
 #define _20		20, 20, 20, 20
 #define _24		24, 24, 24, 24
 #define _25		25, 25, 25, 25
+
 	vdso_lpad
 	/*
 	 * The ABI requires s0-s9 saved.
@@ -127,44 +134,62 @@ SYM_FUNC_START(__arch_chacha20_blocks_nostack)
 	mv		state14, zero
 	mv		state15, zero
 
-	li		i, 10
-.Lpermute:
+.macro	PERMUTE	rotate
+.Lpermute\@:
 	/* odd round */
 	OP_4REG	addw	line0, line1
 	OP_4REG	xor	line3, line0
-	OP_4REG	ROTRI	line3, _16
+	OP_4REG	\rotate	line3, _16
 
 	OP_4REG	addw	line2, line3
 	OP_4REG	xor	line1, line2
-	OP_4REG	ROTRI	line1, _20
+	OP_4REG	\rotate	line1, _20
 
 	OP_4REG	addw	line0, line1
 	OP_4REG	xor	line3, line0
-	OP_4REG	ROTRI	line3, _24
+	OP_4REG	\rotate	line3, _24
 
 	OP_4REG	addw	line2, line3
 	OP_4REG	xor	line1, line2
-	OP_4REG	ROTRI	line1, _25
+	OP_4REG	\rotate	line1, _25
 
 	/* even round */
 	OP_4REG	addw	line0, line1_perm
 	OP_4REG	xor	line3_perm, line0
-	OP_4REG	ROTRI	line3_perm, _16
+	OP_4REG	\rotate	line3_perm, _16
 
 	OP_4REG	addw	line2_perm, line3_perm
 	OP_4REG	xor	line1_perm, line2_perm
-	OP_4REG	ROTRI	line1_perm, _20
+	OP_4REG	\rotate	line1_perm, _20
 
 	OP_4REG	addw	line0, line1_perm
 	OP_4REG	xor	line3_perm, line0
-	OP_4REG	ROTRI	line3_perm, _24
+	OP_4REG	\rotate	line3_perm, _24
 
 	OP_4REG	addw	line2_perm, line3_perm
 	OP_4REG	xor	line1_perm, line2_perm
-	OP_4REG	ROTRI	line1_perm, _25
+	OP_4REG	\rotate	line1_perm, _25
 
 	addi		i, i, -1
-	bnez		i, .Lpermute
+	bnez		i, .Lpermute\@
+.endm
+
+	li		i, 10
+#ifdef VGETRANDOM_ZBB
+	/* Both alternatives must be applied to reach the Zbb loop. */
+	ALTERNATIVE("j .Lgeneric", "nop", 0, RISCV_ISA_EXT_ZBB, CONFIG_RISCV_ISA_ZBB)
+	ALTERNATIVE("j .Lgeneric", "nop", 0, RISCV_ISA_EXT_ZKT, CONFIG_RISCV_ISA_ZBB)
+	.option	push
+	.option	arch, +zbb
+	PERMUTE	roriw
+	.option	pop
+	j	.Ladd
+.Lgeneric:
+#endif
+	PERMUTE	ROTRI
+#ifdef VGETRANDOM_ZBB
+.Ladd:
+#endif
 
 	/* output[0,1,2,3] = copy[0,1,2,3] + state[0,1,2,3] */
 	OP_4REG	addw	line0, copy
