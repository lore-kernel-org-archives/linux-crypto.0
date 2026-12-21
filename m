Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822511;
	b=ymyoe4+pbbBrI0voAkXzdezVePxg46QPGVMX/h5Ce0K1OThGRaBG/hLoKfsfUQCJ8/MG
	 SY7P1fU7+9B3K2hx4rHwli2n4rXS1aKFVLa1tLXjizmywPnbUDVQ1qr3ePm21zTunXqJ3
	 HvoFV/c5Jp7+NOzH/1ii/XiLuJTreoJXNPdMRjyaCzsF9vPogVNuXZJZ8JcFeOjHHhErG
	 0CGRQCA2b7yCVfJFRdSbW9jEMIw6ObbvHi9ORT2fXBBg5ggZjMZJGJJ2Z3IXJd3cMiwNA
	 2VaenQAJWRuPK62eZOZII2niiJdoyiQQIquuTw2V77gy3qObp1EceqZDzIpOGwvrXHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YMBHIx43UK46w893PAzXDMMLxGuJ9Mx+RQYc0uldnq4=;
	b=x6RCOHOAH8K3AAZBmglIzmStcJikDkUHotQ8pq+f3oMFlr6n/yNKBZ3JHOHvb0ASUjFX
	 IPLFj8Tw6f8B3hbSuy057Z2LlC4lc7PDS3heje8M0A6nz+dCjtUqlA7SRGUvaXcQkfmYG
	 Q3BXreEbKQR0TR8fb6S3VLZmLysw4sGV+7xyUp30e97sk8rPZne+qDbN5di08bOEVPMud
	 +eRXk1PJXv0+N9Vcoix4vFrvXTM/INzvV0tkJ5zPE7wtexJ7Xk/eNM5G1UreGyBVE51yL
	 PL2PAACy/IOats9v0rb4bU6TrjuihObbYeSSkyxQaZxbnfoIXdzs26DQrr4MDNmtYrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xy59PNEG;
	arc=none smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69DED606A6B0
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 03:08:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69DED606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xy59PNEG
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-680b9ae988fso3480534d50.2
        for <linux-crypto@vger.kernel.org>; Sun, 20 Dec 2026 19:08:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822510; x=1798427310; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YMBHIx43UK46w893PAzXDMMLxGuJ9Mx+RQYc0uldnq4=;
        b=Xy59PNEG9NbtTLkeXzT+gW26Jwkfo5iZ0ZHznk/aVosAUHifQBYtndtLhn/4z677ng
         hg4DBkaZmc8TT9uUsdzd5bbrZ5FKKdELSsCxgvQgMjQWXiXnCdf4FVc9v7crd19TitfS
         zOCvLY1Z0eeHLwbqNsX58Xyl+BRDLG0oerjBbJemUrpWo6PETctyCdU8raRIWm6PlrPm
         SHDoQtNMp7QP2v9g4d/b3I3bBCVaSbeyqQpdM8M/eI5lgk+ADREhZnaKVEDHduJzmac/
         qlNUtzYlJDpHeR52kFZ4aS8tHisIpptUi7yE05B6X3fAgomn27ZXv26w1qJCOdrH1QwG
         SFvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822510; x=1798427310;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YMBHIx43UK46w893PAzXDMMLxGuJ9Mx+RQYc0uldnq4=;
        b=pa94hBpYyLnW6rGJ6LXZzr/c5ahPiZuEkNLC8Nj3aRQTBz+x78wAsB95M4U/7aSD9d
         /4El42wp/m5TiG9oJesJ3eJbhQEGS7SCNyXIggeMkJC7WH91c2lTKPs7ulmuVGi7zqmW
         4TmUuDGbX5R4CjEPaTFEg9INNvfVDA/RxTemypG9KF7vDBKnPpKiNnx0ll9AXwsKWqV7
         AEBBzfgoPIORsN/kj9JePDghxBhDVQ5OiNvaRsNQGmfQlI2iUHag0NdFNsYHgUO4VuZc
         YcBVqcvCq1wTC2gL4l5rXNSO4J8v7mtNW5sU3I9J6V3y5XU/4dOeeUXu5I2KNcGI4ixY
         Rpsg==
X-Forwarded-Encrypted: i=1; AL+hErGd5dIcfJX+AsKJFRzySs0G19Y1Gj2JdEUV33QvQpmGDJ1MbumXlCT7TzhSiVhSGCxHUAJyiPX8nxd2JA0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPz7JHkr3oSA8XCWrtVXa3dVVYcmAs+e8s1N/wQUAu5hh5zFH5
	rOTwl645KBmBkz0mxg2yvyjcr0u1gYvyeGYxBgSBcBDtcrEEtf1hU9H9
X-Gm-Gg: AZFdTZej+oYH/+CtOUJdoAtRmQ22K48lZpzXymFu7mqIDlEEkEePLSE6N1zPbLl042S
	D5zgWQhpS9cPHtEbWSUKRHjY72pnpcEEbeTMIhp2tVETgNtQ6XK2DUtnerD8GZ0LTaFdwK5lyET
	8IW6IOqBiijX4gC9XNmGlFGueIATcTp9K7oQVEswdgebjfRovEcM+F6J/DgE9XprzO2qukMpoqx
	Fed7NCc9WMsK2Ggxi0n8aoQ3Dx7vw5Rr28NfQ/ectfHDgSCVYVRtlCw+LOa0ipPFqpsDtb0BEFw
	ioRKGEt20iYZC5k8x6uevBPfI3bNXFzl7sdVSFMVHrD3nOd4wF5vpzXdItuegiZySg9ToNF1sC6
	SomPyz7EE6KtZxeZhkzbSSyZSIaVTUMsd+jIP2nUYpRiETvly0tSrDZh5gevng0O0W2p63Rjc2F
	nuATiFSAMj2BP0H7Z14xWCnx0u58/cH+Ct8P1lWp2UUXLXV8sm2pgl62MNXGWUYQm0Sr4zF+BRV
	SN/qv+imiKMdkcMfd1BNt126hK24AAOTvDkYojjKkYvexuMLNATWAeXxR/qDusTvDnRSVYrMvRn
	xCHk8hA/SQ9FSGWVpSui1+yIiXzfMnA7N5IKTHrRl9P9BsRtIQA3utspN4vGAWV+zexvHOxRtE6
	Rh/tMuw==
X-Received: by 2002:a05:690c:63ca:b0:8b8:f6eb:4f84 with SMTP id 00721157ae682-8b8f6eb50b3mr8515487b3.5.1797822510325;
        Sun, 20 Dec 2026 19:08:30 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e5c522sm28532297b3.14.2026.12.20.19.08.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:29 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Giovanni Cabiddu <giovanni.cabiddu@intel.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: qat-linux@intel.com,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Michael Bommarito <michael.bommarito@gmail.com>,
	Xin Zeng <xin.zeng@intel.com>
Subject: [PATCH 2/5] crypto: qat - reject a migration state too short for a preamble
Date: Mon, 21 Dec 2026 03:08:23 +0000
Message-ID: <20261221030826.2625330-3-jameswidner2@gmail.com>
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

adf_mstate_mgr_init_from_remote() reads the magic, version and preh_len
fields of the remote preamble without checking that the buffer it was
given can hold a preamble.

adf_gen4_vfmig_load_state() passes what is left of the state buffer after
the remote setup data. The setup data may fill the buffer and leave fewer
bytes than a preamble needs (0 to 15). With a 4096-byte setup the fields
are read from the bytes that follow the state allocation and compared
with the expected values; without KASAN the import is normally rejected
because the magic does not match.

Return -EINVAL when the buffer is smaller than the preamble. This
complements the section header check posted by Michael Bommarito [1],
which bounds the section headers but not the preamble itself.

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Link: https://lore.kernel.org/r/20260614130619.2519534-2-michael.bommarito@gmail.com [1]
Fixes: f0bbfc391aa7 ("crypto: qat - implement interface for live migration")
Cc: stable@vger.kernel.org
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
Not tested on QAT hardware or through the VFIO ioctl and write() path.

 drivers/crypto/intel/qat/qat_common/adf_mstate_mgr.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/crypto/intel/qat/qat_common/adf_mstate_mgr.c b/drivers/crypto/intel/qat/qat_common/adf_mstate_mgr.c
index 32aeb795c..ca33e7166 100644
--- a/drivers/crypto/intel/qat/qat_common/adf_mstate_mgr.c
+++ b/drivers/crypto/intel/qat/qat_common/adf_mstate_mgr.c
@@ -265,6 +265,12 @@ int adf_mstate_mgr_init_from_remote(struct adf_mstate_mgr *mgr, u8 *buf, u32 siz
 	int ret;
 
 	adf_mstate_mgr_init(mgr, buf, size);
+	if (size < sizeof(*pre)) {
+		pr_debug("QAT: LM - No room for a preamble in state_mgr (size=%u)\n",
+			 size);
+		return -EINVAL;
+	}
+
 	pre = (struct adf_mstate_preh *)(mgr->buf);
 
 	pr_debug("QAT: LM - Dump state preambles\n");
-- 
2.43.0

