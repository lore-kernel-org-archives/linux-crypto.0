Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704502;
	b=bBAd3mW3cia7Tue8X9PQIp5ltPSY4lu23nQ/3IzNgW9nzWIQZkzFK5AYWG03WpDnvLrk
	 hs148YjN8pAu7T95JlFDskXEp+4gOsSyQxRi2Azn+m2/Q0oZbLF6UCiSSLnZqXSgQk6pr
	 4bsRFeCA2S0pt6+GWRi1rW1x8c+aZSRsHOB6qRdtpQ+o70FGUCZYYjkEj3myWZ3CdyU06
	 HgQc3K+HFH7G2pHa/NBhEOyPXHft4xzJ9CzC1DVQ4X72uC8ziuNT6VvxfVJxhkdQD6mqV
	 OFSqlcMED13bksw98msJ1BeuNSGF7bN5jFPGGR45gHQqfQcYAsH6OZGwIqzRJhm/OMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704502;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-MBO-RS-ID:X-MBO-RS-META;
	bh=WLdybRDLOB3h6jlSHn1qLOIl0gBLYAXeBnyCjrvuYtI=;
	b=zj7g64AoIkN+N/SIB+YTbwrfyLRLnmyKWzDtuKFcwR/k+avLi9XdvHHMtwwlbWJKJ/If
	 iqUCvdhX9wqLcPG1nGyulAn7S69H1ZXj1XPgGy9BvkFBcgIaE42irLihDuqPo2v59WuLA
	 C/MmorR6Cau3syMHW0rnd7wfja0LEOTSOXS0Y0rzRhI2LY43h1Tbo/sVWag+W/cRPISiM
	 e6hRO654tk1mX3vQLQ2VnpXUDCC72j+jU3MxOqvLFrRBjgETE2ORpm+cmgmj9IOPhjU3O
	 wrrEvljzBs2aFChUSxL+FYe5oCQK7TnCs6Cxy463pAcEM8b/DdiVLtoi5ciRfFvtTiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=CxsZDfJm;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CBE2606A32F
	for <linux-crypto@vger.kernel.org>; Sat, 19 Dec 2026 18:21:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CBE2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=CxsZDfJm
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jsCXL1Rb6zMlqy;
	Sat, 19 Dec 2026 19:21:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797704498;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=WLdybRDLOB3h6jlSHn1qLOIl0gBLYAXeBnyCjrvuYtI=;
	b=CxsZDfJmMhA0oHUvzZWg+bqNgojUR2nR4+SXv3qZf49cHEOovNeGRZ9Rn2UkJ4MbaonFBe
	8JDqXJ/PRVe2irJA5hrGNVM9Am02FkZna0tHfK5Ma0UYbZaNDwmzwkspLiGGfZTse4sTWZ
	RE97E0BsVBS0zG/ZUYKPabi0SjKW4bgotCRCa2TzoKtrh/kR2YifTQBLoVZZ2YDX8pxmla
	fe0XfhVBB1NgKbZATaUP65a92DT3jPTDcOPlWpgcFwvGdlTGaiX7QKO7QJ8wCmVnd+kvz2
	hp8oSb86oQqVmfUPBwYVsiIb3t8llZKL/m/2GWC+ZzG5D8hNtHhBdzItg1wVgg==
From: Lukas Beckmann <lbckmnn@mailbox.org>
Subject: [PATCH 0/2] lib/crypto: x86/sha1: Limit FPU section length
Date: Sat, 19 Dec 2026 19:21:16 +0100
Message-Id: <20261219-x86-sha1-fpu-chunking-v1-0-ce54b69423ab@mailbox.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrB1IIqTaqxQXGidmWkgl0xRBv
 LtRl2/x/wZCiUngWW2Q6M/C31ig6wpcGOJMyFMxGGWsNrrFtbUoYdDol4wu5PjhOKPvmu5hrJq
 IFJR2SeR5vb6v/rbk8U3ud85g3w8oRdy7eQAAAA==
X-Change-ID: 20261218-x86-sha1-fpu-chunking-f9397260dee0
To: Eric Biggers <ebiggers@kernel.org>, 
 "Jason A. Donenfeld" <Jason@zx2c4.com>, Ard Biesheuvel <ardb@kernel.org>
Cc: linux-crypto@vger.kernel.org, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 linux-rt-devel@lists.linux.dev, x86@kernel.org, 
 Lukas Beckmann <lbckmnn@mailbox.org>
X-Mailer: b4 0.15.2
X-MBO-RS-ID: 909d0a8b632a3f6e641
X-MBO-RS-META: t8jgfw5nq9oh3uko5eix6aciks4zc5rr

This is a follow up to
https://lore.kernel.org/all/20261216202933.GH2008@quark/
It adds the yielding to SHA-1 as it has been added to SHA-2.

The first patch adds the actual yielding.
The second patch is an optional cleanup that makes it possible to reuse the same
yielding logic for AVX2 and can be dropped if not wanted.
   
KUnit tests pass. The benchmark was extended by a 1M length locally.
Throughput on an Intel Atom x7425E at 2 GHz (median of 9 runs) in MB/s:

               SHA-NI            AVX2             AVX           SSSE3
    len before  after   before  after   before  after   before  after
     64    364    362      149    144      150    147      150    148
    128    591    589      225    220      226    224      225    226
    256    860    858      332    331      302    300      303    301
     4K   1497   1497      561    561      450    449      447    447
     1M   1574   1571      588    582      465    462      462    460

Signed-off-by: Lukas Beckmann <lbckmnn@mailbox.org>
---
Lukas Beckmann (2):
      lib/crypto: x86/sha1: Limit FPU sections to 4 KiB
      lib/crypto: x86/sha1: Use DEFINE_X86_SHA1_FN for the AVX2 path

 lib/crypto/x86/sha1.h | 53 ++++++++++++++++++++++++++++++---------------------
 1 file changed, 31 insertions(+), 22 deletions(-)
---
base-commit: 994605127bfdccd0a0616e44b89289b35a4302f8
change-id: 20261218-x86-sha1-fpu-chunking-f9397260dee0

Best regards,
--  
Lukas Beckmann <lbckmnn@mailbox.org>

