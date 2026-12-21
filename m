Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822511;
	b=isvy/kbKBQiKIvS4xXd2MqA7WYIJicV6ihNoiZddVhFweDQ0uN9TMGXHoMruUViVJE9z
	 sKGbge9Lqp8TrRcx/ZYaNn/X/qWLXGLfFyDf2OsSgvgm/YATHB0zZHdmRooOT1ysG+dzE
	 QPnMD2ir4yN7mOjrvW+GqN8Bp1y9dlTWgR4VFa1s2hUaOSkMgAQRpfWxoabEjkEAlzwdO
	 9Tq8gdPsV0OD6nkRdzRqKMH3ABUqN7Eyd+3FJ2UdGGY4rJDAjlTQDoj0nury0yVEWUZ0Q
	 kYEZSybIdah2dKxECnknGOza2T/kKVlnz7uodqvFaEVtwq4cJMseBTpBaKGBBPjDlcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CL/4wjteNI0hyU1nlsWLiKN+74VCLGNS1KUs+J7lUDI=;
	b=0+Q6Rt01RkIRjZpIhXEzaI3/e94LHaP463pC5UB5HOzO/6aAcO443f2DJHNj6yFnW1J1
	 TlIUq7L10OsBQ3VnLiSfm9SXBKnaKyuH3OtvzbEgOLjmss8l4v+NjXMwosYHLUF/j6zvF
	 I/w/DSzjRM0UfQR3OMQMhtjpHLajuN2qp12d5ryQVNe10zFnMWTJk2B2ETbSaSNr5+yBY
	 xpIDh6rYtmiRd8+cjowr6Le0bTUtYJ5CZb6l+3WQEeFhBICIig0oqVRroLILH05ZveQtK
	 /NmW2EXPHM57F117FKUTxbw7RSkXnyNVtMo83To+c4lKvcNVOuxajmN1zCBF8jNQvIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dp0uRBSn;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C54606A6AA
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 03:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5C54606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dp0uRBSn
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4d543b6b6so23837617b3.3
        for <linux-crypto@vger.kernel.org>; Sun, 20 Dec 2026 19:08:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822510; x=1798427310; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CL/4wjteNI0hyU1nlsWLiKN+74VCLGNS1KUs+J7lUDI=;
        b=dp0uRBSn+oxBhLczLKTYb/eFHHbSr/zA2e1iO8CtisMtQspkgzFSqAeeEe9TrGMOoA
         L+MqksEk2uo02++QQ2gLYxEL3x3TFgTyYmr+wUbhe/TkE7D4GiZ8QBdWv68os5OCaACO
         TfcLeZN5QF7eRvjz7wLHqQVWgB+EU9IcuLvgi1vnU6uJ4vy25xOGCAlTaGE2wlFCpTKZ
         n1o4VwPCwcE6oSGn7abccbfmaxAX1hPTvSnq/IfcP57vhgGugTG+GzbsaQOpTOQ38m1P
         Nmhg1KzFPbfzz4GhIznL4WNxjr19N86U33Q9nuUH1vq7CDATTSRmLAfheabyjZilRhgD
         yrwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822510; x=1798427310;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CL/4wjteNI0hyU1nlsWLiKN+74VCLGNS1KUs+J7lUDI=;
        b=vOHEXv7AysoNlVnmd4jc+AJLlmBmA3LfNwnmpPSp88c8Mk8nYDebfYqHeBmg6Ej+7X
         c2URicbee9gh2fjhSsyqn++hXQBlupOo64PTmYgTh8+dyaQUtAv/LojNjmKF8iqjWi3r
         sWNq8HK0jLFQaeOwfigr7UMeY0YJ9Irm9Qs1MvVE1j0EiLOPmbqPZqdcML/NP3ongUOh
         Png4zPSGheioQYsx9ZbwWW/wl/zkF3TKNlAwAH+/k9nz2nO3oQZCQVHAs+5M6MoJXRwZ
         45MUqgUppo/1u2d/zkau5SxdzFzyG8gUw2OmVAFIeem4BXfCYfOOab1X54kHCF4ATBVG
         YwwQ==
X-Forwarded-Encrypted: i=1; AL+hErH2PAw90E0ni6Dslhiw+Tw8Nxg75pVUus7dWwr362jI657XP3G1HrMaw9sggovCNBUCF7l1YTcT1iVIw6Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8jmcwhz1DGtqvTVD/CPuEiOR6JbmRIbmVtKDYL7IRuQOMwjCS
	c8doz7mmTXngor4fb3qDayZD7/omBs4YhXS9BImQiRZsh//pkVCnhLMk
X-Gm-Gg: AZFdTZfoGP1PJgtwJVt8ASMfODpPfMbB4QezV8lRQNCbwfEttmUM2YRmSCkbw1PDFH9
	zUvLFXVVn0rCYovbtsCnFRWsk0myP0zApRcWVf9/katRjJfgnZJlmW/o1wwbfitvRYF70Pk18mj
	0ydZThgJQ+POfKeJzsoLWcxj7kLn5j2AlRIxGE3gBLmsPMiJ8Ly429CCJMgOsVhNEW5w3BdbJte
	l64liNK6l//v2I8ga0bhGYLajFQO7F+v2axCMLeGVYl0Kwp9M//RhnOkcgeJ+s6lK94R+vpijP5
	95p93bdgADFVBGUwmvvz5r5I/pC73ab6iFono2VqZIw7Xh9F1oalRp5PxycEcocS2p/z1ncQCbl
	QioEZwCfWbQTMwkIBelojt93G3dWIsW1CQ7qVX01p1jQJcu1FueAU8b2veAtOkbufwq+pjPLENo
	itaZxujCVdPUWaXFDEh0s1GkWEc/1MnjTI1b1preVnCJai97wvBC8eht+BpocIknRBY3W3jUPg+
	Lu0cNKLA1VL+poPfuARzgxn1rtfgxBhtKoa8M0WD1X51T6Rm+KXVZ/3DDQ+iA/wvpw6EDEMlaXn
	ogS+jErUcWGRt78orw4424aAn7NJvid6/xPZSmOKKKw0iuYjVGru7Q6bijWQ75x9toez/WLDkk6
	AW7TjXw==
X-Received: by 2002:a05:690c:68e:b0:8b7:afc9:a319 with SMTP id 00721157ae682-8b8e341f1fbmr16909537b3.82.1797822509695;
        Sun, 20 Dec 2026 19:08:29 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e5c522sm28532297b3.14.2026.12.20.19.08.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:28 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Giovanni Cabiddu <giovanni.cabiddu@intel.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: qat-linux@intel.com,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Michael Bommarito <michael.bommarito@gmail.com>,
	Xin Zeng <xin.zeng@intel.com>
Subject: [PATCH 1/5] crypto: qat - check the size of the ring bank state on import
Date: Mon, 21 Dec 2026 03:08:22 +0000
Message-ID: <20261221030826.2625330-2-jameswidner2@gmail.com>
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

adf_mstate_sect_lookup() calls adf_gen4_vfmig_load_etr_regs() with the
payload of a "mregs" section of the remote migration state and its size.
The function ignores the size and passes the payload to
bank_state_restore() as a complete struct adf_bank_state, which is 472
bytes.

The section walk only guarantees that the bytes a section claims are
inside the state buffer, so a shorter "mregs" section passes, including
an empty one whose header ends at the end of the 4096-byte buffer. For
that one adf_bank_state_restore() reads past the allocation: on the
devices that use this code (4xxx, 420xx and 6xxx, two rings per bank)
it reads fields from the first 132 bytes of the structure and writes the
ring base, configuration, head and tail values and the interrupt
settings taken from them to the CSRs of the bank. No debug option is
involved.

Reject a bank state section that is smaller than struct adf_bank_state.
adf_gen4_vfmig_save_etr_regs() always stores a complete structure, so
streams produced by the driver are not affected.

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Fixes: f0bbfc391aa7 ("crypto: qat - implement interface for live migration")
Cc: stable@vger.kernel.org
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
Not tested on QAT hardware or through the VFIO ioctl and write() path.
Whether the owner of the VF can read back what is written to its ring
CSRs was not checked. The cover letter lists the tests.

Stable: applies as it is to 7.3.y and 6.18.y. 6.12.y has the bug but
needs a backport, because the structure is named struct bank_state there.

Streams from older kernels: the save side has stored the whole structure
since f0bbfc391aa7, and the structure is the same 472 bytes in 6.12.119
(struct bank_state) and at this base, so their streams pass the new
check. The layout in 6.10 and 6.11 was not checked.

 drivers/crypto/intel/qat/qat_common/adf_gen4_vf_mig.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/crypto/intel/qat/qat_common/adf_gen4_vf_mig.c b/drivers/crypto/intel/qat/qat_common/adf_gen4_vf_mig.c
index d8b961b2f..c79b916fd 100644
--- a/drivers/crypto/intel/qat/qat_common/adf_gen4_vf_mig.c
+++ b/drivers/crypto/intel/qat/qat_common/adf_gen4_vf_mig.c
@@ -357,6 +357,13 @@ static int adf_gen4_vfmig_load_etr_regs(struct adf_mstate_mgr *sub_mgr,
 	u32 pf_bank_nr;
 	int ret;
 
+	if (size < sizeof(struct adf_bank_state)) {
+		dev_dbg(&GET_DEV(accel_dev),
+			"Invalid size %u of regs for vf%d bank%d\n",
+			size, vf_bank_info->vf_nr, vf_bank_info->bank_nr);
+		return -EINVAL;
+	}
+
 	pf_bank_nr = vf_bank_info->bank_nr + vf_bank_info->vf_nr * hw_data->num_banks_per_vf;
 	ret = hw_data->bank_state_restore(accel_dev, pf_bank_nr,
 					  (struct adf_bank_state *)state);
-- 
2.43.0

