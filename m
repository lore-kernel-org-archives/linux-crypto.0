Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666707;
	b=AVVcLI2IU+xnQXpxQVcd7Yr9aPFMvzpzqK9108k5aofY09PglufYLpwi8GDuDDevhN4/
	 V6soTzBTgGoI1RGz0z4ec6pVAnxAbrmdySuc1H9OaoazqVJTakJELKdS4IbOaBn71rkLc
	 tb/9XYvV5g0vObrnvbGJdylkCmqpckJag52VnY0ap4g3b5L9YmjGccf8RRsPh5lZJP2Xo
	 jfTglURYchaSkSOvM6Yx93A5rTudRftxrrSZBHI0dneOWpvBduw2BU3vWp1DsRaVJP21D
	 A5kaYyt/YG6le5e46e4pQuKZTb0Zdqof/FvOO3fqv/+4OD78MHfYCbk88J9kGfzcL+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666707;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=44shn0hoUCI/Pvk927xpXeWvceY7sotYtgyRo0T56AU=;
	b=14TUC+3uzOsq2pnNJ/i61RPbjGNWIQJovZTiN3MhL9n4PdLXELKznyGktR7W5PgkK0lz
	 47VtkFpgwqsPLvh1MDW1e+0vjFT7UEltbQXlvFF/zYL02MoM0gF+3yLiab4sokEh3b4w6
	 QLUy3AOUX48rWyw8xHPg3WwWvYgf3ddBcVNyjqDv9Vm3NUuGrm/rT8+tMwmQbc0enGGte
	 Qn/DliNlKOk/3Us2ihWktsxQ4CwjSowYD5w9g40CW+83kBk7GVhbESuJgOmAZMzzV62eI
	 1OUuS+2CYcQ2cNjY+jSYbLMJrMio6T7L1GzJe/V3xkSCgzueHEAZFFIBeZ/NmIvlZtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CgQayn7G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22176606A68B;
	Mon,  7 Dec 2026 18:05:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CgQayn7G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A63861F00A22;
	Mon,  7 Dec 2026 18:05:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666706;
	bh=44shn0hoUCI/Pvk927xpXeWvceY7sotYtgyRo0T56AU=;
	h=From:To:Cc:Subject:Date;
	b=CgQayn7GfkUJ9XL9FQOcFegtYcGQaWRuDdnEU3JKuvmgxjrjt49Wl8LcW4wikuOuf
	 Qa0nXskIBhzzuMi1yVPWBxWdPNdc563vz+ShTPX0B2HsSHab7nIIhQqSxqWdCnNm/h
	 I9OmblVIw62u8eIwivzU/r2xOFAr/lLvGDYn/FWPEP6jvb0OC35Pj5DMgOdvX9SR+B
	 G2tyVtCUfqH6b4FyPhxcLWeVDgfM3QatCR2ZEfGBuxXsDjWrlWhbVODr1whUD/y9kJ
	 Z/8NtNNMrFNlraxbTNxCsiS2RcA/GHR7o34w01JVOkj7uMS6mc726RqQx0AvZ53gP5
	 qC6931iM/f+dw==
From: Tycho Andersen <tycho@kernel.org>
To: Ashish Kalra <ashish.kalra@amd.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Naveen N Rao <naveen.rao@amd.com>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Tycho Andersen (AMD)" <tycho@kernel.org>
Subject: [PATCH v1] crypto: ccp - Add firmware hints for Turin
Date: Mon,  7 Dec 2026 11:04:28 -0700
Message-ID: <20261207180428.1790508-1-tycho@kernel.org>
X-Mailer: git-send-email 2.56.1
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

From: "Tycho Andersen (AMD)" <tycho@kernel.org>

Turin has two relevant model ranges 00-0Fh and 10-1Fh. Add
MODULE_FIRMWARE() for both ranges so that it is included in the
initramfs.

The driver already requests firmware for these names in
sev_get_firmware(), but that only works if the firmware is actually
included in the initramfs (or if ccp is probed later).

Signed-off-by: Tycho Andersen (AMD) <tycho@kernel.org>
---
 drivers/crypto/ccp/sev-dev.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/crypto/ccp/sev-dev.c b/drivers/crypto/ccp/sev-dev.c
index 8c2af8e24855..862ecbd0b8ee 100644
--- a/drivers/crypto/ccp/sev-dev.c
+++ b/drivers/crypto/ccp/sev-dev.c
@@ -88,6 +88,8 @@ MODULE_FIRMWARE("amd/amd_sev_fam17h_model0xh.sbin"); /* 1st gen EPYC */
 MODULE_FIRMWARE("amd/amd_sev_fam17h_model3xh.sbin"); /* 2nd gen EPYC */
 MODULE_FIRMWARE("amd/amd_sev_fam19h_model0xh.sbin"); /* 3rd gen EPYC */
 MODULE_FIRMWARE("amd/amd_sev_fam19h_model1xh.sbin"); /* 4th gen EPYC */
+MODULE_FIRMWARE("amd/amd_sev_fam1ah_model0xh.sbin"); /* 5th gen EPYC */
+MODULE_FIRMWARE("amd/amd_sev_fam1ah_model1xh.sbin"); /* 5th gen EPYC dense */
 
 static bool psp_dead;
 static int psp_timeout;

base-commit: 4a0b86f8d3026460046cf6a2177527c85737809d
-- 
2.56.1

